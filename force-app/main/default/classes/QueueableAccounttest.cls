@isTest
public class QueueableAccounttest {
    @isTest
    public static void testQueueableAccount(){
        //Create the test lead data
        Lead l = new Lead();
        l.LastName = 'Test 1 from apex';
        l.Company = 'EF Education First';
        l.Status = 'Open - Not Contacted';
        l.Industry = 'Education';
        l.Street = 'Chelsea Manor Street';

        test.startTest();
        QueueableAccount.queueableAccountRun = false;
        insert l;
        test.stopTest();

        //Assert to check if the account has been created with company = EF Education First
        Account insertedAcc = [SELECT Id, Name FROM Account WHERE Name =: l.Company LIMIT 1];
        system.assertEquals('EF Education First', insertedAcc.Name, 'Account name does not match with lead company');
    }

    @isTest
    public static void testQueueableContact(){
        //Create the test lead data
        Lead l = new Lead();
        l.LastName = 'Test 1 from apex';
        l.Company = 'EF Education First';
        l.Status = 'Open - Not Contacted';
        l.Industry = 'Education';
        l.Street = 'Chelsea Manor Street';
        insert l;

        Account acc = new Account(Name=l.Company);
        insert acc;

        Map<Lead,Account> leadsWithAccount = new Map<Lead,Account>();
        leadsWithAccount.put(l,acc);

        test.startTest();
        QueueableContact qCon = new QueueableContact(leadsWithAccount);
        system.enqueueJob(qCon);
        test.stopTest();

        //Assert to check if the contact has been created with company = EF Education First
        Contact insertedCon = [SELECT Id, Name FROM Contact WHERE Name =: l.Name LIMIT 1];
        system.assertEquals('EF Education First', insertedCon.Name, 'Contact name does not match with lead Name');
    }
}