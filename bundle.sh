#!/usr/bin/env bash
# Keep beside release.sh. Example: ./bundle.sh 0.11.1
# Only the bundle gets a new tag. release.sh creates the local tag at publication.
set -euo pipefail

fail() { printf 'Stopped. %s\n' "$*" >&2; exit 1; }
usage() { echo "Usage: ./bundle.sh VERSION    Example: ./bundle.sh 0.11.1"; }
if [[ ${1:-} == --help || ${1:-} == -h ]]; then usage; exit 0; fi
if [[ $# != 1 || ! $1 =~ ^v?[0-9]+\.[0-9]+\.[0-9]+$ ]]; then usage >&2; exit 2; fi

version=${1#v}
tag=v$version
name=app.secrets-of-meditation.com-$version
output=releases/$name.bundle
cd -- "$(dirname -- "$0")"
cd -- "$(git rev-parse --show-toplevel)"
commit=$(git rev-parse --verify HEAD)
echo "[1/4] Checking main at ${commit:0:12} for $tag"
[[ $(git branch --show-current) == main ]] || fail "Switch to main first."
[[ $(git rev-parse --is-shallow-repository) == false ]] || fail "A full clone is needed for complete history."
[[ -z $(git status --porcelain --untracked-files=no) ]] || fail "Commit or stash tracked changes first."
if git show-ref --verify --quiet "refs/tags/$tag"; then
    [[ $(git rev-parse "refs/tags/$tag") == "$commit" ]] ||
        fail "$tag already exists and is not a lightweight tag at HEAD. No tags were changed."
fi

# Guard against accidentally labeling an Android build with a different version.
if git cat-file -e "$commit:app/build.gradle" 2>/dev/null; then
    declared=$(git show "$commit:app/build.gradle" | awk '$1 == "versionName" {print $2}' | tr -d "\"'")
    [[ $declared == "$version" ]] || fail "app/build.gradle declares ${declared:-no version}, expected $version."
fi

apk=releases/$name.apk
checksum=checksums/$name.apk.sha256
ready=false
if [[ -f $apk ]] && git cat-file -e "$commit:$checksum" 2>/dev/null; then
    expected=$(git show "$commit:$checksum")
    actual=$(cd releases && sha256sum "$name.apk")
    [[ $actual == "$expected" ]] || fail "APK differs from the checksum committed in $checksum."
    echo "      APK checksum matches."
    ready=true
else
    echo "      Source only. Publishing also requires $apk and a committed $checksum."
fi

mkdir -p releases
[[ ! -L $output && ( ! -e $output || -f $output ) ]] || fail "Unexpected destination $output."
work=$(mktemp -d releases/.bundle.XXXXXXXX)
trap 'rm -rf -- "$work"' EXIT
repo=$work/source.git
candidate=$work/$name.bundle

# Build in an isolated local clone. No refs or tags in the working repo are changed.
echo "[2/4] Bundling complete main history and reachable version tags"
git clone -q --local --bare --branch main --single-branch . "$repo"
[[ $(git -C "$repo" rev-parse HEAD) == "$commit" ]] || fail "main changed during bundling. Try again."
if ! git -C "$repo" show-ref --verify --quiet "refs/tags/$tag"; then
    git -C "$repo" tag --no-sign "$tag" "$commit"
fi
refs=(refs/heads/main HEAD)
while IFS= read -r ref; do
    if [[ $ref =~ ^refs/tags/v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then refs+=("$ref"); fi
done < <(git -C "$repo" for-each-ref --merged="$commit" --format='%(refname)' refs/tags)
git -C "$repo" bundle create "$PWD/$candidate" "${refs[@]}"

echo "[3/4] Verifying the bundle in an empty repository"
git init -q --bare "$work/check.git"
git -C "$work/check.git" bundle verify "$PWD/$candidate" >"$work/verification.log" 2>&1 || {
    cat "$work/verification.log" >&2
    fail "Bundle verification failed."
}
heads=$(git bundle list-heads "$candidate")
for ref in HEAD refs/heads/main "refs/tags/$tag"; do
    grep -Fxq "$commit $ref" <<<"$heads" || fail "Unexpected bundle ref $ref."
done

echo "[4/4] Saving $output"
if [[ -f $output ]] && cmp -s "$candidate" "$output"; then
    echo "      Identical bundle already present."
else
    if [[ -f $output ]]; then
        backup=releases/$name.previous.bundle
        i=1
        while [[ -e $backup || -L $backup ]]; do
            backup=releases/$name.previous-$i.bundle
            i=$((i + 1))
        done
        ln -- "$output" "$backup"
        echo "      Previous bundle saved as $backup"
    fi
    mv -- "$candidate" "$output"
fi
sha256sum "$output"
echo "Done. No commits, tags or remotes changed in this checkout."
if [[ $ready == true ]]; then echo "Check with ./release.sh $version --dry-run"; fi
