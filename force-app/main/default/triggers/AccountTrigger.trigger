trigger AccountTrigger on Account (after insert,after update, before delete) 
{
    if(trigger.isafter && trigger.isinsert)
    {
      AccountTriggerHandler.createCon(trigger.new);
      AccountTriggerHandler.createopportunity(trigger.new);
    }
    
    if(trigger.isafter && trigger.isupdate)
    {
       AccountTriggerHandler.updateOwneronContacts(trigger.new,trigger.oldmap);
       AccountTriggerHandler.createopportunitywhenaccountindustryisAgriculture(trigger.new,trigger.oldmap);
       AccountTriggerHandler.updateBillingCityOnContact(trigger.new,trigger.oldmap);
    }
    
    if(trigger.isbefore && trigger.isdelete)
    {
       AccountTriggerHandler.throwErrorWhenUserTryToDeletedAccount(trigger.old,trigger.oldmap);
    }
    
}