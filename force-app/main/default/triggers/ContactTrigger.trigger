trigger ContactTrigger on Contact (after insert,after update,after delete) 
{
    if(trigger.isafter && trigger.isInsert)
    {
        //ContactTriggerHandler.countNumberOfContactsOnInsert(trigger.new);
    }

    if(trigger.isafter && trigger.isupdate)
    {
        //ContactTriggerHandler.countNumberOfContactsOnUpdate(trigger.new);
    }

    if(trigger.isafter && trigger.isdelete)
    {
        //ContactTriggerHandler.countNumberOfContactsOnDelete(trigger.old);
    } 
}