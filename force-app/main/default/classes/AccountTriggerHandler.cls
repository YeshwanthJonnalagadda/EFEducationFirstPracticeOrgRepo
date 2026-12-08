public class AccountTriggerHandler 
{
	public static void createCon(List<Account>accList)
    {
        List<Contact>conList = new List<Contact>();
        for(Account acc:accList)
        {
            Contact con=new Contact();
            con.LastName = acc.Name+' con';
            con.AccountId = acc.Id;
            conList.add(con);
        }
        insert conList;
    }
    
    public static void updateOwneronContacts(List<Account>newvalues,map<Id,Account>oldvalues)
    {
        List<Id>accIds = new List<Id>();
        for(Account afterUpdateAcc:newvalues)
        {
            if(afterUpdateAcc.OwnerId != oldvalues.get(afterUpdateAcc.Id).OwnerId)
               {
                  accIds.add(afterUpdateAcc.Id);                  
               }
        }
        List<Account>accsandcons = [SELECT Id,OwnerId,(SELECT Id,OwnerId FROM Contacts) FROM Account WHERE Id IN : accIds];
        List<Contact>contactstoupdate = new List<Contact>();
        for(Account acc:accsandcons)
        {
            List<Contact>contactsofacc = acc.contacts;
            for(Contact con:contactsofacc)
            {
                con.OwnerId = acc.OwnerId;
                contactstoupdate.add(con);
            }
        }
        if(contactstoupdate.size()>0)
        {
            update contactstoupdate;
        }
    }
    
    public static void createopportunity(List<Account>accountList)
    {
        List<Opportunity>oppList = new List<Opportunity>();
        for(Account acc:accountList)
        {
            if(acc.Industry == 'Agriculture')
            {
               	Opportunity opp = new opportunity();
            	opp.Name = acc.Name;
                opp.StageName = 'Prospecting';
                opp.Amount = 0;
                opp.CloseDate = system.today()+90;
                opp.AccountId = acc.Id;
                oppList.add(opp);
            }            
        }
        insert oppList;
    }
    
    public static void createopportunitywhenaccountindustryisAgriculture(List<Account>newValues,Map<Id,Account>oldValues)
    {
        List<Opportunity>oppList = new List<Opportunity>();
        for(Account acc:newValues)
        {
            if(acc.Industry=='Agriculture' && oldValues.get(acc.Id).Industry!='Agriculture')
            {
                Opportunity opp = new opportunity();
                opp.Name = acc.Name;
                opp.StageName = 'Prospecting';
                opp.Amount = 0;
                opp.CloseDate = system.today()+90;
                opp.AccountId = acc.Id;
                oppList.add(opp); 
            }
        }
        insert oppList;
    }
    
    public static void throwErrorWhenUserTryToDeletedAccount(List<Account>acc,Map<Id,Account>accMap)
    {
        Map<Id,Account>mapOfAccountsAndContacts = new map<Id,Account>([SELECT Id, (SELECT Id from Contacts) From Account WHERE Id IN:accMap.KeySet()]);
        for(Account eachAcc:acc)
        {
            if(!mapOfAccountsAndContacts.get(eachAcc.id).Contacts.isEmpty())
            {
                eachAcc.adderror('Account has an associated Contact so cannot be deleted');
            }            
        }
    }

    public static void updateBillingCityOnContact(List<Account>newValues, Map<Id,Account>oldValues)
    {
        List<Id>allAccounts = new List<Id>();
        for(Account eachAcc:newValues)
        {
            if(eachAcc.BillingCity != oldValues.get(eachAcc.Id).BillingCity)
            {
                allAccounts.add(eachAcc.Id);
            }
        }
        List<Account>allAccsAndCons = [SELECT BillingCity, Id, (SELECT Id, AccountId,MailingCity from Contacts) from Account where Id IN:allAccounts with user_mode];
        List<Contact>consToUpdate = new List<Contact>();
        for(Account acc:allAccsAndCons)
        {
            List<Contact>cons = acc.Contacts;
            for(Contact eachCon: cons)
            {
                eachCon.MailingCity = acc.BillingCity;
                consToUpdate.add(eachCon);
            }
        }
        update as user consToUpdate;
        
    }
}