public with sharing class MatterOutcomeCleanupScheduler
    implements Schedulable {

    // Salesforce calls this method at the scheduled time
    public void execute(SchedulableContext context) {

        // Launch the existing Batch Apex job
        Database.executeBatch(
            new MatterOutcomeCleanupBatch(),
            100
        );
    }
}