@isTest
public class OpportunityTriggerHandlerTest 
{
    @isTest
    Public static void preventDeletingClosedOpportunityTest()
    {
        //Create Test Data
        Opportunity opp = new Opportunity(Name = 'Yesh opp',CloseDate = date.today(),StageName = 'Closed Won');
        Profile TestProfile = [SELECT Id, Name from Profile where Name = '1.TestProfile'];
        User test1user = new User(FirstName = 'test1', LastName = 'user', Alias = 'teu', Email = 'test1user@gmail.com', Username = 'test1user@gmail.com.1',
                                  ProfileId = TestProfile.Id, EmailEncodingKey='UTF-8', LanguageLocaleKey='en_US', LocaleSidKey='en_US', 
                                  TimeZoneSidKey = 'America/Los_Angeles');
        
        //Insert the opportunity as a test1user
        system.runAs(test1user)
        {
            insert opp;  
        }
        
        //Assertion: check whether the opportunity is inserted or not
        Opportunity insertedOpp = [SELECT Id, Name, StageName from Opportunity where Name = 'Yesh opp'];
        system.assertEquals('Closed Won', insertedOpp.StageName);
        
        
        //First we will try to delete the opportunity as the 'test1user' who has profile = '1.TestProfile'
        system.runAs(test1user)
        {
            try
            {
                delete opp;
            }
            catch(DmlException e)
            {
                system.assert(e.getmessage().contains('Closed Won Opportunities cannot be deleted.'));
            }  
        }
        
        //Second we will try to delete the opportunity as the system administrator
        delete opp;
        List<Opportunity>newOpp = [SELECT Id, Name from Opportunity where Name = 'Yesh opp' Limit 1];
        system.assertEquals(0,newOpp.size());
         
    }

    @isTest 
    public static void updateTotalOpportunityAmountTest()
    {
        //create Test Account Data
        Account acc = new Account(Name = 'yesh');
        insert acc;

        //create Test Opportunity Data
        List<Opportunity> insertOpps = new List<Opportunity>();
        Integer i;
        for(i=1;i<6;i++)
        {
        Opportunity opp = new Opportunity();
        opp.Name = 'yeshOpp'+i;
        opp.AccountId = acc.Id;
        opp.StageName = 'Prospecting';
        opp.CloseDate = Date.today();
        opp.Amount = 1000;

        insertOpps.add(opp);
        }
        insert insertOpps;

        //Query inserted Opportunity
        List<Opportunity> insertedOpps = [SELECT Id, StageName, Amount from Opportunity where Name IN ('yeshOpp1','yeshOpp2') Limit 2];
        system.debug(insertedOpps.size());
        List<Opportunity> updatedOppsList = new List<Opportunity>();

        //Update the stage to Closed Won
        for(Opportunity eachinsertedOpps : insertedOpps)
        {
            eachinsertedOpps.StageName = 'Closed Won';
            updatedOppsList.add(eachinsertedOpps);
        }

        test.startTest();
        Update updatedOppsList;
        test.stopTest();

        List<Opportunity> closedWonOpps = [Select Id,Amount from Opportunity where StageName = 'Closed Won' And AccountId =:acc.Id];
        system.debug(closedWonOpps.size());
        Decimal totalAmount = 0;
        for(Opportunity eachOpp:closedWonOpps)
        {
            totalAmount += eachOpp.Amount;
        }

        //check the TotalOpportunityAmount on the yesh
        Account updatedAcc = [SELECT Id, TotalOpportunityAmount__c from Account where Id =:acc.Id];
        System.debug(updatedAcc.TotalOpportunityAmount__c);
        System.Assert.areEqual(updatedAcc.TotalOpportunityAmount__c, totalAmount);
    }

}