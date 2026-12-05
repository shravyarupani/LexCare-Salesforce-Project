public with sharing class MatterService {
@AuraEnabled(cacheable=true)
    public static List<Legal_Matter__c> getMattersForClient(Id clientId) {

        if (clientId == null) {
            return new List<Legal_Matter__c>();
        }

        List<Legal_Matter__c> matters = [
            SELECT Id,
                   Name,
                   Matter_Status__c,
                   Priority__c,
                   Matter_Type__c,
                   Filing_Date__c
            FROM Legal_Matter__c
            WHERE Client__c = :clientId
            ORDER BY CreatedDate DESC
            LIMIT 200
        ];

        return matters;
    }
}