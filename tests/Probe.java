import com.secrets_of_meditation.app.*;
import java.util.*;
import java.nio.charset.StandardCharsets;
import java.security.*;
import java.time.*;

public class Probe {
    static boolean verbose;
    static final Map<String,Long> duration = new HashMap<>();

    static void validate(String name, long total, Plan plan) {
        long end = 0;
        String last = "";
        for (Cue cue : plan.getEvents()) {
            if (cue.getAt() < end)
                throw new AssertionError(name + " " + last + " overlaps " + cue + " by " + (end - cue.getAt()));
            long ms = duration.get(cue.getClip());
            end = cue.getAt() + ms;
            if (end > total && !(cue.getAt() == total && cue.getClip().equals("rin")))
                throw new AssertionError(name + " overruns timer: " + cue);
            if (cue.getClip().equals("aum") && !"AUM".equals(plan.getStages().entrySet().stream()
                    .filter(e -> e.getKey() <= cue.getAt()).max(Map.Entry.comparingByKey()).orElseThrow().getValue()))
                throw new AssertionError("Chant outside the AUM stage");
            last = cue.getClip();
        }
    }
    static String fingerprint(Object value) throws Exception {
        String s = value.toString();
        if (verbose) return s;
        return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(s.getBytes(StandardCharsets.UTF_8)));
    }
    static void run(String name, int min, Recipe recipe, int[] rules, boolean chant, boolean guided, boolean reverse, int interval) throws Exception {
        long total = min*60000L;
        var parts = SequenceKt.divide(min,recipe);
        Plan raw = TimelineKt.program(min, chant, guided, recipe, reverse, rules);
        Plan mixed = TimelineKt.softened(OptionsKt.withIntervals(raw,total,interval),total);
        validate(name, total, raw);
        validate(name, total, TimelineKt.withInvitation(raw,180000000L,0));
        validate(name, total, mixed);
        var ambient = AmbienceKt.soundWindows(mixed.getStages(),total,15,"");
        var specific = AmbienceKt.soundWindows(mixed.getStages(),total,5,"1,-1,3,7,0,9,15,0");
        System.out.println(name+" "+fingerprint(parts)+" "+fingerprint(raw)+" "+fingerprint(mixed)+" "+fingerprint(ambient)+" "+fingerprint(specific));
    }
    static int[] all(int value) {
        int[] rules = new int[7];
        Arrays.fill(rules,value);
        return rules;
    }
    public static void main(String[] args) throws Exception {
        for (String line : java.nio.file.Files.readAllLines(java.nio.file.Path.of("build/checks/durations.txt"))) {
            var fields = line.split(" ");
            duration.put(fields[0], Long.parseLong(fields[1]));
        }
        verbose = args.length>0;
        Recipe complete = new Recipe("2345",125,0,"");
        for (int m=15;m<=180;m++) {
            for (int i=0;i<3;i++) {
                run("Complete-"+m+"-"+i,m,complete,all(i),true,true,false,0);
            }
        }
        Random rng = new Random(102);
        for (int j=0;j<1024;j++) {
            int m = 15+rng.nextInt(166);
            int[] rules = rng.ints(7,0,3).toArray();
            List<String> ids = Arrays.asList("2","3","4","5");
            Collections.shuffle(ids,rng);
            Recipe r = new Recipe(String.join("", ids), (j%128)&125, j%4, "");
            run("Variant-"+j,m,r,rules,rng.nextBoolean(),true,rng.nextBoolean(),new int[]{0,-1,5,15,25,60}[j%6]);
        }
        for (int m:new int[]{15,30,45,60,180}) run("Silent-"+m,m,complete,all(2),false,false,false,0);
        run("Manual",30,new Recipe("3245",125,0,"v6,30,125,0,0,385,240,240,575,0"),all(1),true,true,false,5);
        var values = new ArrayList<Object>();
        for(int p=0;p<=100;p++){
            for(String s:Arrays.asList("Rain","Ocean","Wind","Birds"))values.add(AmbienceKt.natureGain(s,p));
            values.add(AmbienceKt.natureEnvelope(p*99L,10000-p*99L));
            values.add(AmbienceKt.updatedNatureLevel(p));
        }
        System.out.println("Gains "+fingerprint(values));
        values.clear();
        for(int mask=1;mask<=127;mask++) {
            Reminder r = new Reminder(42,mask,5,15,"full",true);
            for(String s:new String[]{"2026-03-28T23:52:00+01:00[Europe/Amsterdam]","2026-10-24T23:47:00+02:00[Europe/Amsterdam]"})
                values.add(r.next(ZonedDateTime.parse(s)));
        }
        System.out.println("Reminders "+fingerprint(values));
    }
}
