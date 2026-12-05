@isTest
private class MatterServiceTest {

    @isTest
    static void testGetMattersForClient() {

        // Create a client Account
        Account client = new Account(
            Name = 'LexCare MatterService Test Client'
        );
        insert client;

        // Create a Legal Matter
        Legal_Matter__c matter = new Legal_Matter__c(
            Client__c = client.Id,
            Matter_Status__c = 'In Progress',
            Priority__c = 'Medium',
            RecordTypeId = Schema.SObjectType.Legal_Matter__c
    .getRecordTypeInfosByDeveloperName()
    .get('Civil_Matter')
    .getRecordTypeId(),
            Matter_Type__c = 'Family'
        );
        insert matter;

        Test.startTest();

        List<Legal_Matter__c> results =
            MatterService.getMattersForClient(client.Id);

        Test.stopTest();

        // Verify that the client's matter is returned
        System.assertEquals(1, results.size());

        System.assertEquals(
            matter.Id,
            results[0].Id
        );

        System.assertEquals(
            'In Progress',
            results[0].Matter_Status__c
        );
    }

    @isTest
    static void testGetMattersForNullClientId() {

        Test.startTest();

        List<Legal_Matter__c> results =
            MatterService.getMattersForClient(null);

        Test.stopTest();

        // Verify that an empty list is returned
        System.assertEquals(0, results.size());
    }
}