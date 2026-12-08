trigger LeadTrigger on Lead (after insert) {
    if(trigger.isInsert && trigger.isAfter){
        QueueableAccount job = new QueueableAccount(trigger.new);
        Id jobId = system.enqueueJob(job);
    }

}