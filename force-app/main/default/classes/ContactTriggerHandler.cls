public with sharing class ContactTriggerHandler 
{
    public static void countNumberOfContactsOnInsert(List<Contact>values) 
    {
        //Extract the account Ids from the inserted contacts
        Set<Id>allAccIds = new Set<Id>();
        for(Contact c:values)
        {
            allAccIds.add(c.AccountId);
        }

        //Extract all contacts related to the extracted Accounts
        List<Contact> allCons = [SELECT Id, AccountId from Contact where AccountId IN: allAccIds with user_mode];

        //Map of account Ids and count of the contacts
        Map<Id, Integer> accIdandcontcount = new Map<Id, Integer>();
        for(Contact eachCon:allCons)
        {
            if(!accIdandcontcount.containsKey(eachCon.AccountId))
            {
                accIdandcontcount.put(eachCon.AccountId,1);
            }
            else
            {
                accIdandcontcount.put(eachCon.AccountId, accIdandcontcount.get(eachCon.AccountId) + 1);
            }
        }

        List<Account>acctoupdate = [SELECT Id,Total_Contacts_Count__c from Account where Id IN:accIdandcontcount.keyset() with user_mode];
        for(Account eachacc:acctoupdate)
        {
            eachacc.Total_Contacts_Count__c = accIdandcontcount.get(eachacc.Id);
        }
        update as User acctoupdate;   

    }

    public static void countNumberOfContactsOnUpdate(List<Contact>updatedvalues)
    {
        //Extract the account Ids from the updated contacts
        Set<Id>allAccIds = new Set<Id>();
        for(Contact c:updatedvalues)
        {
            allAccIds.add(c.AccountId);
        }  
        
        //Extract all contacts related to the extracted Accounts 
        List<Contact> allCons = [SELECT Id, AccountId from Contact where AccountId IN: allAccIds with user_mode];

        //Map of account Ids and count of the contacts
        Map<Id, Integer> accIdandcontcount = new Map<Id, Integer>();
        for(Contact eachCon:allCons)
        {
            if(!accIdandcontcount.containsKey(eachCon.AccountId))
            {
                accIdandcontcount.put(eachCon.AccountId,1);
            }
            else
            {
                accIdandcontcount.put(eachCon.AccountId, accIdandcontcount.get(eachCon.AccountId) + 1);
            }
        }

        List<Account>acctoupdate = [SELECT Id,Total_Contacts_Count__c from Account where Id IN:accIdandcontcount.keyset() with user_mode];
        for(Account eachacc:acctoupdate)
        {
            eachacc.Total_Contacts_Count__c = accIdandcontcount.get(eachacc.Id);
        }
        update as User acctoupdate; 
    }

    public static void countNumberOfContactsOnDelete(List<Contact>deletedvalues)
    {
        //Extract the account Ids from the deleted contacts
        Set<Id>allAccIds = new Set<Id>();
        for(Contact c:deletedvalues)
        {
            allAccIds.add(c.AccountId);
        }  
        
        //Extract all contacts related to the extracted Accounts
        List<Contact> allCons = [SELECT Id, AccountId from Contact where AccountId IN: allAccIds with user_mode];

        //Map of account Ids and count of the contacts
        Map<Id, Integer> accIdandcontcount = new Map<Id, Integer>();
        for(Contact eachCon:allCons)
        {
            if(!accIdandcontcount.containsKey(eachCon.AccountId))
            {
                accIdandcontcount.put(eachCon.AccountId,1);
            }
            else
            {
                accIdandcontcount.put(eachCon.AccountId, accIdandcontcount.get(eachCon.AccountId) + 1);
            }
        }

        List<Account>acctoupdate = [SELECT Id,Total_Contacts_Count__c from Account where Id IN:accIdandcontcount.keyset() with user_mode];
        for(Account eachacc:acctoupdate)
        {
            eachacc.Total_Contacts_Count__c = accIdandcontcount.get(eachacc.Id);
        }
        update as User acctoupdate; 
    }
}