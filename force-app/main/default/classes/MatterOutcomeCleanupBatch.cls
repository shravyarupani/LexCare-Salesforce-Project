public with sharing class MatterOutcomeCleanupBatch
    implements Database.Batchable<SObject> {

    public Database.QueryLocator start(
        Database.BatchableContext bc
    ) {
        return Database.getQueryLocator([
            SELECT Id,
                   Name,
                   Matter_Status__c,
                   Case_Outcome__c
            FROM Legal_Matter__c
            WHERE Case_Outcome__c IN (
                'Won',
                'Lost',
                'Settled',
                'Dismissed'
            )
            AND Matter_Status__c != 'Closed'
        ]);
    }

    public void execute(
        Database.BatchableContext bc,
        List<SObject> scope
    ) {
        List<Legal_Matter__c> matters =
            new List<Legal_Matter__c>();

        for (SObject record : scope) {
            Legal_Matter__c matter =
                (Legal_Matter__c) record;

            matter.Matter_Status__c = 'Closed';
            matters.add(matter);
        }

        Database.SaveResult[] results =
            Database.update(matters, false);

        for (Integer i = 0; i < results.size(); i++) {
            if (!results[i].isSuccess()) {
                for (Database.Error error :
                    results[i].getErrors()
                ) {
                    System.debug(
                        'Failed Matter: ' +
                        matters[i].Name +
                        ' | Error: ' +
                        error.getMessage()
                    );
                }
            }
        }
    }

    public void finish(Database.BatchableContext bc) {
        System.debug(
            'LexCare Matter Outcome Cleanup Batch completed.'
        );
    }
}