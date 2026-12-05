@IsTest
private class LawyerSpecializationCheckTest {

    @IsTest
    static void testSingleMatterType() {

        Id civilRecordTypeId =
            Schema.SObjectType.Legal_Matter__c
                .getRecordTypeInfosByDeveloperName()
                .get('Civil_Matter')
                .getRecordTypeId();

        Legal_Matter__c matter = new Legal_Matter__c(
            RecordTypeId = civilRecordTypeId,
            Matter_Type__c = 'Contract'
        );
        insert matter;

        Test.startTest();
        List<String> results =
            LawyerSpecializationCheck.getMatterType(
                new List<Id>{ matter.Id }
            );
        Test.stopTest();

        System.assertEquals(1, results.size());
        System.assertEquals('Contract', results[0]);
    }

    @IsTest
    static void testMultipleMatterTypes() {

        Id civilRecordTypeId =
            Schema.SObjectType.Legal_Matter__c
                .getRecordTypeInfosByDeveloperName()
                .get('Civil_Matter')
                .getRecordTypeId();

        Id criminalRecordTypeId =
            Schema.SObjectType.Legal_Matter__c
                .getRecordTypeInfosByDeveloperName()
                .get('Criminal_Matter')
                .getRecordTypeId();

        List<Legal_Matter__c> matters = new List<Legal_Matter__c>{
            new Legal_Matter__c(
                RecordTypeId = civilRecordTypeId,
                Matter_Type__c = 'Property'
            ),
            new Legal_Matter__c(
                RecordTypeId = criminalRecordTypeId,
                Matter_Type__c = 'Litigation'
            )
        };
        insert matters;

        Test.startTest();
        List<String> results =
            LawyerSpecializationCheck.getMatterType(
                new List<Id>{ matters[0].Id, matters[1].Id }
            );
        Test.stopTest();

        System.assertEquals(2, results.size());
        System.assertEquals('Property', results[0]);
        System.assertEquals('Litigation', results[1]);
    }

    @IsTest
    static void testNonexistentMatterId() {

        Id fakeId = Id.valueOf(
            Legal_Matter__c.SObjectType.getDescribe().getKeyPrefix()
            + '000000000001'
        );

        Test.startTest();
        List<String> results =
            LawyerSpecializationCheck.getMatterType(
                new List<Id>{ fakeId }
            );
        Test.stopTest();

        System.assertEquals(1, results.size());
        System.assertEquals(null, results[0]);
    }
}