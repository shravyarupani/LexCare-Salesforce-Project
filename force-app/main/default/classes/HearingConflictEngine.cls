public class HearingConflictEngine {

    private HearingConflictPolicy policy;

    public HearingConflictEngine(
        HearingConflictPolicy selectedPolicy
    ) {
        policy = selectedPolicy;
    }

    public Boolean canSchedule(String status) {
        return !policy.isIgnoredStatus(status);
    }
}