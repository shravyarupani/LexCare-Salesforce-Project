public abstract class BaseHearingConflictPolicy
    implements HearingConflictPolicy {

    protected Set<String> ignoredStatuses =
        new Set<String>();

    public Boolean isIgnoredStatus(String status) {
        return ignoredStatuses.contains(status);
    }
}