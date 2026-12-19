"""Read the actual length of each single-stream Opus file for the scheduler tests."""
import struct
from pathlib import Path

for audio in sorted(Path('app/src/main/assets').glob('*.ogg')):
    data = audio.read_bytes()
    head = data.index(b'OpusHead')
    preskip, = struct.unpack_from('<H', data, head + 10)
    last = data.rindex(b'OggS')
    assert data[last + 5] & 4, audio.name
    samples, = struct.unpack_from('<Q', data, last + 6)
    assert samples > preskip
    print(audio.stem, (samples - preskip + 47) // 48)
