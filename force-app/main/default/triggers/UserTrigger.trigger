trigger UserTrigger on User (after insert, before update) 
{
	if(trigger.isAfter && trigger.isInsert)
    {
        UserTriggerHandler.addUserToGroupOnInsert(trigger.new);
        UserTriggerHandlerPS queueableClass = new UserTriggerHandlerPS(trigger.new);
        Id JobId = system.enqueueJob(queueableClass);
    }
    
    if(trigger.isbefore && trigger.isupdate)
    {
        UserTriggerHandler.addUserToGroupOnUpdate(trigger.new, trigger.oldmap);
    }
}