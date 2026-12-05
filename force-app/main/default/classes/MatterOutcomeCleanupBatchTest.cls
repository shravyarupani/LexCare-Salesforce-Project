@isTest
private class MatterOutcomeCleanupBatchTest {

    @isTest
    static void testBatchClosesMatterWithFinalOutcome() {

        // Create a test client
        Account client = new Account(
            Name = 'LexCare Batch Test Client'
        );
        insert client;

        // Create a Legal Matter
        Legal_Matter__c matter = new Legal_Matter__c(
            Client__c = client.Id,
            RecordTypeId = Schema.SObjectType.Legal_Matter__c
    .getRecordTypeInfosByDeveloperName()
    .get('Criminal_Matter')
    .getRecordTypeId(),
Matter_Type__c = 'Litigation',
            Matter_Status__c = 'In Progress',
            Priority__c = 'Medium',
            Case_Outcome__c = 'Pending'
        );
        insert matter;

        // Give the matter a final outcome
        matter.Case_Outcome__c = 'Settled';
        update matter;

        // Simulate an old inconsistent record
        matter.Matter_Status__c = 'In Progress';
        update matter;

        Test.startTest();

        // Run the Batch Apex job
        Database.executeBatch(
            new MatterOutcomeCleanupBatch(),
            100
        );

        Test.stopTest();

        // Retrieve the updated matter
        Legal_Matter__c result = [
            SELECT Matter_Status__c,
                   Case_Outcome__c
            FROM Legal_Matter__c
            WHERE Id = :matter.Id
        ];

        // Verify the batch corrected the status
        System.assertEquals(
            'Settled',
            result.Case_Outcome__c
        );

        System.assertEquals(
            'Closed',
            result.Matter_Status__c
        );
    }
}