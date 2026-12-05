trigger LegalMatterTrigger on Legal_Matter__c (
    before insert,
    before update,
    after update
) {

    if (Trigger.isBefore) {

        if (Trigger.isInsert) {
            LegalMatterTriggerHandler.beforeInsert(
                Trigger.new
            );
        }

        if (Trigger.isUpdate) {
            LegalMatterTriggerHandler.beforeUpdate(
                Trigger.new,
                Trigger.oldMap
            );
        }
    }

    if (Trigger.isAfter && Trigger.isUpdate) {
        LegalMatterTriggerHandler.afterUpdate(
            Trigger.new,
            Trigger.oldMap
        );
    }
}