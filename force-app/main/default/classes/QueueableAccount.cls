public class QueueableAccount implements Queueable {
    @TestVisible private static Boolean queueableAccountRun = true;
    List<Lead>leads = new List<Lead>();
    public QueueableAccount(List<Lead> newLeads) {
        this.leads = newLeads;
    }

    public void execute(QueueableContext context){
        Map<Lead,Account> leadswithAccount = new Map<Lead,Account>();

        for(Lead eachLead:leads){
            Account acc = new Account();
            acc.Name = eachLead.Company;
            acc.Industry = eachLead.Industry;
            acc.BillingStreet = eachLead.Street;

            leadswithAccount.put(eachLead, acc);
        }
        insert leadswithAccount.values();

        if(queueableAccountRun){
        QueueableContact qCon = new QueueableContact(leadswithAccount);
        Id jobId = System.enqueueJob(qCon);
        }
    }
}