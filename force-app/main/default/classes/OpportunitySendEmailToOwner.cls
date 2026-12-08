public class OpportunitySendEmailToOwner 
{
	Public static void sendEmailToOppOwnerandAccOwner(List<Opportunity>newValues,Map<Id,Opportunity>oldvalues)
    {
        /*
        List<Id>allOppIds = new List<Id>();
        for(Opportunity opp:newValues)
        {
            if(opp.StageName == 'Closed Won' && oldvalues.get(opp.Id).StageName != 'Closed Won')
            {
                allOppIds.add(opp.Id);
            }
        }
        List<Opportunity>opportunities = [SELECT Id, Name, Owner.Email, Account.Owner.Email from Opportunity where Id IN:allOppIds];
                
        List<Messaging.SingleEmailMessage> mails = new List<Messaging.SingleEmailMessage>();
        for(Opportunity eachOpp:opportunities)
        {
            Messaging.SingleEmailMessage eMessage = new Messaging.SingleEmailMessage();
            if(eachOpp.Owner.Email == eachOpp.Account.Owner.Email)
            {
                eMessage.setToAddresses(new List<string>{eachOpp.Owner.Email});
            }
            else
            {
                eMessage.setToAddresses(new List<string>{eachOpp.Owner.Email,eachOpp.Account.Owner.Email});
            }
            eMessage.setSubject('Opportunity-Closed Won');
            eMessage.setPlainTextBody('Below Opportunity is Closed Won.\n'+
                                     'Opportunity Id :'+eachOpp.Id + '\n'+
                                     'Opportunity Name :'+eachOpp.Name);
            mails.add(eMessage);
        }
        Messaging.sendEmail(mails);
        */
        system.debug('commented the whole code');
    }
}