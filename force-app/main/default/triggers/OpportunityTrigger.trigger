trigger OpportunityTrigger on Opportunity (before update, before delete,after update) 
{
    if(trigger.isbefore && trigger.isdelete)
    {
        OpportunityTriggerHandler.preventDeletingClosedOpportunity(trigger.old,trigger.oldmap);
    }
    
    if(trigger.isafter && trigger.isupdate)
    {
        OpportunitySendEmailToOwner.sendEmailToOppOwnerandAccOwner(trigger.new,trigger.oldmap);
        OpportunityTriggerHandler.updateTotalOpportunityAmount(trigger.new);
    }

    if(trigger.isbefore && trigger.isupdate)
    {
        OpportunityValidationTriggerHandler.OpportunityValidation(trigger.new,trigger.oldMap);
    }
}