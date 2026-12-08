@isTest
public with sharing class ContactTriggerHandlerTest 
{
    //Test method for inset operation
    @isTest
    public static void countNumberOfContactsOnInsertTest() 
    {
        //Create test account data
        Account acc1 = new Account(Name = 'Test Account 1');
        insert acc1;

        //Create test contact data
        List<Contact>cons = new List<Contact>();
        for(integer i=1;i<5;i++)
        {
            Contact con = new Contact();
            con.AccountId = acc1.Id;
            con.LastName = 'Test Contact' + i;
            cons.add(con);
        }
        insert cons;

        //Query inserted accunt1 record.
        Account insertedAccount1 = [SELECT Id,Total_Contacts_Count__c from Account where Id =: acc1.Id];

        //Assertion
        system.assertEquals(5, insertedAccount1.Total_Contacts_Count__c, 'Count does not match with expected');

    }

    //Test method for update operation
    @isTest
    public static void countNumberOfContactsOnUpdateTest()
    {
        //Create test account data
        Account acc1 = new Account(Name = 'Test Account count 1');
        insert acc1;
        Account acc2 = new Account(Name = 'Test Account count 2');
        insert acc2;

        //create test contact data
        Contact con1 = new Contact (AccountId = acc1.Id, LastName = 'Test Contact 101');
        insert con1;

        //Query inserted account1, account2
        Account insertedAccount1 = [SELECT Id,Total_Contacts_Count__c from Account where Id =: acc1.Id];
        system.debug('Count on account1 ='+insertedAccount1.Total_Contacts_Count__c);
        Account insertedAccount2 = [SELECT Id,Total_Contacts_Count__c from Account where Id =: acc2.Id];
        system.debug('Count on account2 ='+insertedAccount2.Total_Contacts_Count__c);

        //Assertion
        system.assertEquals(2, insertedAccount1.Total_Contacts_Count__c, 'count is not 2');

        //Update the Test Contact 101
        con1.AccountId = acc2.Id;
        update con1;

        //Query on Account1, Accoun2
        Account updatedAccount1 = [SELECT Id, Total_Contacts_Count__c from Account where Name = 'Test Account count 1'];
        system.debug('count on account1 after update ='+updatedAccount1.Total_Contacts_Count__c);
        Account updatedAccount2 = [SELECT Id, Total_Contacts_Count__c from Account where Name = 'Test Account count 2'];
        system.debug('count on account2 after update ='+updatedAccount2.Total_Contacts_Count__c);

        //Assertion
        system.assertEquals(2, updatedAccount2.Total_Contacts_Count__c, 'Count is not 2');
        
    } 

    //Test method for delete operation
    @isTest
    Public static void countNumberOfContactsOnDeleteTest()
    {
        //Create test account data
        Account acc1 = new Account(Name = 'Test Account count 1');
        insert acc1;

        //create test contact data
        Contact con1 = new Contact (AccountId = acc1.Id, LastName = 'Test Contact 101');
        insert con1;
        Contact con2 = new Contact (AccountId = acc1.Id, LastName = 'Test Contact 102');
        insert con2;

        //Query the inserted account
        Account insertedAccount = [SELECT Id,Total_Contacts_Count__c from Account where Name = 'Test Account count 1'];
        system.debug('count on the Account1 ='+insertedAccount.Total_Contacts_Count__c);

        //Assertion
        system.assertEquals(3, insertedAccount.Total_Contacts_Count__c, 'count is not 3');

        //Delete the contact 'Test Contact 102'
        Contact contodelete = [SELECT Id from Contact where Name = 'Test Contact 102'];
        delete contodelete;

        //Query the account after the delete operation
        Account afterdelete = [SELECT Id,Total_Contacts_Count__c from Account where Name = 'Test Account count 1'];
        system.debug('count on the Account1 ='+afterdelete.Total_Contacts_Count__c);

        //Assertion
        system.assertEquals(2, afterdelete.Total_Contacts_Count__c, 'Count is not 2');

    }

}