public class OpportunityTriggerHandler 
{
    public static void preventDeletingClosedOpportunity(List<Opportunity>values,Map<Id,Opportunity>IdsandValues)
    {
        Profile adminProfile = [SELECT Id, Name from Profile where Name = 'System Administrator' limit 1];  //Get the admin profile Id and Name
        for(Opportunity opp:values)                                                                         //Iterate each Opportunity record
        {
            if(opp.StageName == 'Closed Won' && UserInfo.getProfileId() <> adminProfile.Id)                 //check if Stage is Closed Won and user who is trying to delete the opportunity is not system administrator
            {
                opp.addError('Closed Won Opportunities cannot be deleted.');                                //Display error message
            }
            
        }
    }

    public static void updateTotalOpportunityAmount(List<Opportunity>newValues)
    {
        system.debug('Trigger Fired');
        List<Opportunity>closedwonOpportunities = new List<Opportunity>();
        for(Opportunity opp:newValues)
        {
            if(opp.StageName == 'Closed Won')
            {
                closedwonOpportunities.add(opp);         
            }
        }

        Set<Id> accIds = new Set<Id>();
        if (closedwonOpportunities.size() > 0) 
        {
            for(Opportunity opp:closedwonOpportunities )
            {
                accIds.add(opp.AccountId);
            }
        }

        List<Account> accountsToUpdate = [SELECT Id, TotalOpportunityAmount__c, (select Id, StageName, Amount, AccountId from Opportunities) from Account where Id IN :accIds];
        Decimal totalAmount = 0;
        for(Account acct:accountsToUpdate)
        {
            for(Opportunity opp:acct.Opportunities)
            {
                if(opp.StageName == 'Closed Won')
                {
                    totalAmount += opp.Amount; 
                }
            }

            acct.TotalOpportunityAmount__c = totalAmount;
        }
        
        Update accountsToUpdate;

    }
}