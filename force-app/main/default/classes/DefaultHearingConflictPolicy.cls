public class DefaultHearingConflictPolicy
    extends BaseHearingConflictPolicy {

    public DefaultHearingConflictPolicy() {
        for (Hearing_Conflict_Rule__mdt rule :
             Hearing_Conflict_Rule__mdt.getAll().values()) {

            if (rule.Active__c &&
                String.isNotBlank(rule.Status_To_Ignore__c)) {

                ignoredStatuses.add(rule.Status_To_Ignore__c);
            }
        }
    }
}