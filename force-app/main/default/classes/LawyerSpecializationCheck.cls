public with sharing class LawyerSpecializationCheck {

    @InvocableMethod(label='Get Matter Type')
    public static List<String> getMatterType(List<Id> matterIds) {

        Map<Id, Legal_Matter__c> matterMap =
            new Map<Id, Legal_Matter__c>([
                SELECT Id, Matter_Type__c
                FROM Legal_Matter__c
                WHERE Id IN :matterIds
            ]);

        List<String> results = new List<String>();

        for (Id matterId : matterIds) {
            Legal_Matter__c matter = matterMap.get(matterId);

            results.add(
                matter == null ? null : matter.Matter_Type__c
            );
        }

        return results;
    }
}