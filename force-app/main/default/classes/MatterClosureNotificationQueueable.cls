public with sharing class MatterClosureNotificationQueueable
    implements Queueable {

    private List<Id> matterIds;

    // Constructor receives the Legal Matter IDs
    public MatterClosureNotificationQueueable(
        List<Id> matterIds
    ) {
        this.matterIds = matterIds == null
            ? new List<Id>()
            : matterIds.clone();
    }

    // Salesforce runs this method in the background
    public void execute(QueueableContext context) {

        if (matterIds.isEmpty()) {
            return;
        }

        // Get the matter and its client contact email
        List<Legal_Matter__c> matters = [
            SELECT Id,
                   Name,
                   Matter_Status__c,
                   Client_Contact__c,
                   Client_Contact__r.Email
            FROM Legal_Matter__c
            WHERE Id IN :matterIds
              AND Matter_Status__c = 'Closed'
        ];

        List<Messaging.SingleEmailMessage> emails =
            new List<Messaging.SingleEmailMessage>();

        for (Legal_Matter__c matter : matters) {

            // Skip if no client contact or email exists
            if (
                matter.Client_Contact__c == null ||
                String.isBlank(
                    matter.Client_Contact__r.Email
                )
            ) {
                continue;
            }

            Messaging.SingleEmailMessage email =
                new Messaging.SingleEmailMessage();

            email.setToAddresses(
                new List<String>{
                    matter.Client_Contact__r.Email
                }
            );

            email.setSubject(
                'LexCare - Matter Status Update'
            );

            email.setPlainTextBody(
                'The status of your legal matter ' +
                matter.Name +
                ' has been updated to Closed. ' +
                'Please contact your legal representative ' +
                'if you need further information.'
            );

            emails.add(email);
        }

        // Send emails only if there are recipients
        if (!emails.isEmpty()) {
            Messaging.sendEmail(emails, false);
        }
    }
}