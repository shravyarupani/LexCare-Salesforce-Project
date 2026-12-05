public with sharing class LegalMatterTriggerHandler {

    // Before a new Legal Matter is saved
    public static void beforeInsert(
        List<Legal_Matter__c> newMatters
    ) {
        for (Legal_Matter__c matter : newMatters) {
            if (isFinalOutcome(matter.Case_Outcome__c)) {
                matter.Matter_Status__c = 'Closed';
            }
        }
    }

    // Before an existing Legal Matter is updated
    public static void beforeUpdate(
        List<Legal_Matter__c> newMatters,
        Map<Id, Legal_Matter__c> oldMap
    ) {
        for (Legal_Matter__c matter : newMatters) {
            Legal_Matter__c oldMatter = oldMap.get(matter.Id);

            if (
                matter.Case_Outcome__c !=
                oldMatter.Case_Outcome__c
            ) {
                if (isFinalOutcome(matter.Case_Outcome__c)) {
                    matter.Matter_Status__c = 'Closed';
                }
            }
        }
    }

    // After update: notify only when outcome changes
    // and the matter becomes Closed
    public static void afterUpdate(
        List<Legal_Matter__c> newMatters,
        Map<Id, Legal_Matter__c> oldMap
    ) {
        List<Id> closedMatterIds = new List<Id>();

        for (Legal_Matter__c matter : newMatters) {
            Legal_Matter__c oldMatter = oldMap.get(matter.Id);

            Boolean outcomeChanged =
                matter.Case_Outcome__c !=
                oldMatter.Case_Outcome__c;

            Boolean newlyClosed =
                matter.Matter_Status__c == 'Closed' &&
                oldMatter.Matter_Status__c != 'Closed';

            if (
                outcomeChanged &&
                newlyClosed &&
                isFinalOutcome(matter.Case_Outcome__c)
            ) {
                closedMatterIds.add(matter.Id);
            }
        }

        // Enqueue only one job for the whole trigger batch
        if (!closedMatterIds.isEmpty()) {
            System.enqueueJob(
                new MatterClosureNotificationQueueable(
                    closedMatterIds
                )
            );
        }
    }

    // Helper method to identify final outcomes
    private static Boolean isFinalOutcome(String outcome) {
        return outcome == 'Won' ||
               outcome == 'Lost' ||
               outcome == 'Settled' ||
               outcome == 'Dismissed';
    }
}