@isTest
public class AccountTriggerHandlerTest 
{
    @isTest
    public static void createConTest()
    {
    
    //Create test data
    
    List<Account> accList = new List<Account>();
    for(integer i=1;i<=5;i++)
    {
        Account acc=new Account();
        acc.Name = 'Test '+ i;
        accList.add(acc);
    }
    
    //Insert test data    
    
    Test.startTest();
    insert accList;
    Test.stopTest();
        
    //fetch the account that we have inserted
    
    Account insertedAccount = [SELECT Id,Name FROM Account WHERE Id =: accList[0].Id];
        
    //fetch the contact for the above account
    
    Contact insertedContact = [SELECT Id,LastName FROM Contact WHERE AccountId =: accList[0].Id];
    
    //Assert that contact has been created
    
    system.assertEquals('Test 1 con',insertedContact.LastName);
    }
    
    @isTest
    public static void updateconownertest()
    {
      //Create test Account
      Account testAccount = new Account();
      	testAccount.Name = 'Test Account 1';
        insert testAccount;
        
      //Create test contacts
      List<Contact> testContacts = new List<Contact>();
        for(integer i=1;i<=2;i++)
        {
            Contact con = new contact();
            con.LastName = 'Test Contact '+i;
            con.AccountId = testAccount.Id;
            testContacts.add(con);
            
        }
        insert testContacts;
      
      // Set up new owner
        User newOwner = new User(
            FirstName = 'New',
            LastName = 'Owner',
            Alias = 'newowner',
            Email = 'newowner@example.com',
            Username = 'newowner@example.com',
            ProfileId = UserInfo.getProfileId(),
            TimeZoneSidKey = 'GMT',
            LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US'
        );
        insert newOwner;

        // Change the owner of the account
        testAccount.OwnerId = newOwner.Id;
        update testAccount;

        // Query the contacts to check if their owners have been updated
        List<Contact> updatedContacts = [SELECT Id, OwnerId FROM Contact WHERE AccountId = :testAccount.Id];

        // Assert that the contacts have the new owner
        System.assertEquals(newOwner.Id, updatedContacts[0].OwnerId, 'Contact 1 owner not updated');
        System.assertEquals(newOwner.Id, updatedContacts[1].OwnerId, 'Contact 2 owner not updated');   
    }
    
    @isTest
    public static void createopportunitytest()
    {
        //Create test Account
        Account newacc = new account(Name='Test Account',Industry='Agriculture');
        
        Test.startTest();
        insert newacc;
        Test.stopTest();
        
        //Fetch opportunity that is expected to be created.
        List<Opportunity> insertedOpp = [SELECT Id,Name,StageName,Amount,CloseDate,AccountId FROM Opportunity WHERE AccountId =: newacc.Id];
        
        //Assertion
        system.assertEquals(1,insertedOpp.size());
        system.assertEquals(newacc.Id,insertedOpp[0].AccountId);        
        
    }
    
    @isTest
    public static void createopportunitywhenaccountindustryisAgriculturetest()
    {
        //Create test Account
        Account newacc = new account(Name='Test Account',Industry='Manufacturing');
        
        insert newacc;
                
        //Fetch if opportunity there should not be created any.
        List<Opportunity> insertedOpp = [SELECT Id,Name,StageName,Amount,CloseDate,AccountId FROM Opportunity WHERE AccountId =: newacc.Id];
        
        //Assertion
        system.assertEquals(0,insertedOpp.size());
        
        //Update the industry on the inserted account.
        Test.startTest();
        newacc.Industry = 'Agriculture';
        update newacc;
        Test.stopTest();
        
        //Fetch opportunity, there should be one created.
        List<Opportunity> newOpp = [SELECT Id,Name,StageName,Amount,CloseDate,AccountId FROM Opportunity WHERE AccountId =: newacc.Id];
        
        //Assertion
        system.assertEquals(1,newOpp.size());
        system.assertEquals(newacc.Id,newOpp[0].AccountId);
    }
    
    @isTest
    public static void throwErrorWhenUserTryToDeletedAccounttest()
    {
        //Create test data
        Account acc = new Account(Name='Test1');
        insert acc;
   		Contact con = new Contact(LastName='Test1 con',AccountId=acc.Id);
        insert con;
        
        test.startTest();
        try
        {
            delete acc;
        }
        catch(DmlException	e)
        {
            system.assert(e.getMessage().contains('Account has an associated Contact so cannot be deleted'));
        }
        test.stopTest();
    }

    @isTest
    Public static void updateBillingCityOnContactTest()
    {
        //Create test Account data
        Account acc1 = new Account (Name='acc1', BillingCity = 'London');
        insert acc1;

        //Query inserted account
        Account insertedAcc = [SELECT Id,BillingCity from Account where Name = 'acc1' with user_mode];

        //Assertion to check the billingcity is null value
        system.assertEquals('London', insertedAcc.billingcity, 'Should be London');

        //Update the account
        acc1.BillingCity = 'Luton';
        update acc1;

        //Query related contacts of updated account
        Contact updatedCon = [SELECT Id,AccountId,MailingCity from Contact where Account.Name = 'acc1' LIMIT 1];

        //Assertion to check the mailing city is Luton
        system.assertEquals('Luton', updatedCon.MailingCity, 'Mailing city is not Luton');
    }

}