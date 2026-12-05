@isTest
private class LegalMatterTriggerHandlerTest {

    @isTest
    static void testMatterClosesWhenOutcomeSettled() {

        // Create a client Account
        Account client = new Account(
            Name = 'LexCare Test Client'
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

        // Change the outcome to Settled
        matter.Case_Outcome__c = 'Settled';
        update matter;

        // Retrieve the saved record
        Legal_Matter__c savedMatter = [
            SELECT Matter_Status__c,
                   Case_Outcome__c
            FROM Legal_Matter__c
            WHERE Id = :matter.Id
        ];

        // Verify the trigger closed the matter
        System.assertEquals(
            'Closed',
            savedMatter.Matter_Status__c
        );

        System.assertEquals(
            'Settled',
            savedMatter.Case_Outcome__c
        );
    }

    @isTest
    static void testPendingOutcomeDoesNotCloseMatter() {

        Account client = new Account(
            Name = 'LexCare Pending Test Client'
        );
        insert client;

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

        Legal_Matter__c savedMatter = [
            SELECT Matter_Status__c
            FROM Legal_Matter__c
            WHERE Id = :matter.Id
        ];

        System.assertEquals(
            'In Progress',
            savedMatter.Matter_Status__c
        );
    }
    
@isTest
static void testQueueableNotificationWhenMatterCloses() {

    // Create a client
    Account client = new Account(
        Name = 'LexCare Queueable Test Client'
    );
    insert client;

    // Create a client contact with a test email
    Contact clientContact = new Contact(
        LastName = 'Test Contact',
        AccountId = client.Id,
        Email = 'lexcare.test@example.com'
    );
    insert clientContact;

    // Create an open Legal Matter
    Legal_Matter__c matter = new Legal_Matter__c(
        Client__c = client.Id,
        Client_Contact__c = clientContact.Id,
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

    Test.startTest();

    // Final outcome causes the trigger to close the matter
    matter.Case_Outcome__c = 'Settled';
    update matter;

    // Verify that one Queueable job was submitted
    System.assertEquals(
        1,
        Limits.getQueueableJobs(),
        'One notification job should be enqueued.'
    );

    Test.stopTest();

    // Verify the matter was closed
    Legal_Matter__c savedMatter = [
        SELECT Matter_Status__c
        FROM Legal_Matter__c
        WHERE Id = :matter.Id
    ];

    System.assertEquals(
        'Closed',
        savedMatter.Matter_Status__c
    );
}

}