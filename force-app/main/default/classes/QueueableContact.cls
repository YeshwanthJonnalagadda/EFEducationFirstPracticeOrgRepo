public class QueueableContact implements Queueable{
    Map<Lead,Account> leadswithAccount = new Map<Lead,Account>();
    public QueueableContact(Map<Lead,Account> values) {
        this.leadswithAccount = values;
    }

    public void execute(QueueableContext context){
        List<Contact> consToInsert = new List<Contact>();

        for(Lead eachLead:leadswithAccount.keyset()){
            contact con = new Contact();
            con.FirstName = eachLead.FirstName;
            con.LastName = eachLead.LastName;
            con.AccountId = leadswithAccount.get(eachLead).Id;
            consToInsert.add(con);
        }

        insert consToInsert;
    }
}