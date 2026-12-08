@isTest
public class OpportunitySendEmailToOwnerTest 
{
    @isTest
    Public static void sendEmailToOppOwnerTest()
    {
        //Create Account Test Data
        Account newacc = new Account(Name = 'Test class acc');
        
        //Insert newacc
        insert newacc;
        
        //Create Opportunity Test Data
        Opportunity newopp = new Opportunity(Name = 'Test class opp',CloseDate = date.today(),StageName = 'Prospecting',AccountId = newacc.Id);
        
        //Insert newopp
        insert newopp;
        
        //When the 'Test class opp' changed to Closed Won the method Limits.getEmailInvocations() should get updated.
        List<Opportunity>insertedOpp = [SELECT Id, StageName from Opportunity where Name = 'Test class opp' Limit 1];
        test.startTest();
        for (Opportunity opp:insertedOpp)
        {
            opp.StageName = 'Closed Won';
        }
        update insertedOpp;
        system.assertEquals(1,Limits.getEmailInvocations());       
        test.stopTest();
    }
    
    @isTest
    Public static void sendEmailToOppOwnerandAccOwnerTest()
    {
        //Creating User data
        Profile testProfile = [Select Id From Profile Where Name = '1.TestProfile'];
        User testUser = new User(Alias = 'standt', Email='testuser@testclasses.com', 
            EmailEncodingKey='UTF-8', LastName='TestUser', LanguageLocaleKey='en_US', 
            LocaleSidKey='en_US', ProfileId = testProfile.Id, 
            TimeZoneSidKey='America/Los_Angeles', UserName='testuser@testclasses.com');
       
        //Create Account Test Data
        Account acc = new Account(Name = 'Test class acc');
        
        insert acc;
        
        //Create Opportunity Test Data
        Opportunity opp = new Opportunity(Name = 'Test2 class opp',CloseDate = date.today(),StageName = 'Prospecting',AccountId = acc.Id);
        
        system.runAs(testUser)
        {
            insert opp;
        }
        
        //When the 'Test class opp' changed to Closed Won the method Limits.getEmailInvocations() should get updated.
        List<Opportunity>insertedOpp = [SELECT Id, StageName from Opportunity where Name = 'Test2 class opp' Limit 1];
        test.startTest();
        system.runAs(testUser)
        {
           for (Opportunity opp2:insertedOpp)
        {
            opp2.StageName = 'Closed Won';
        }
        update insertedOpp;
        system.assertEquals(1,Limits.getEmailInvocations());       
        test.stopTest(); 
        }
    }
    
}