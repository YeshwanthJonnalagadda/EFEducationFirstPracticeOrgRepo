@isTest
public class UserTriggerHandlerTest 
{
    Public static User createUser(Id pro, string fName, string lName, boolean active)
    {
        User u = new User();
        u.ProfileId = pro;
        u.FirstName = fName;
        u.LastName = lName;
        u.Alias = fName.left(1)+lName.left(4);
        u.Email = fName+'.'+lName+'@vegetable.com';
        u.Username = fName+'.'+lName+'@vegetable.com';
        u.EmailEncodingKey = 'UTF-8';
        u.LanguageLocaleKey = 'en_US';
        u.LocaleSidKey = 'en_US';
        u.TimeZoneSidKey = 'America/Los_Angeles';
        u.IsActive = active;
        
        return u;
    }
    
    //Query the system administrator and standard user profiles
    Public static Profile p = [SELECT Id from Profile where Name = 'System Administrator' Limit 1];
    Public static Profile sUser = [SELECT Id from Profile where Name = 'Standard User' Limit 1];
    
    //Query the Admins group
    Public static Group g = [SELECT Id from Group where Name = 'Admins' Limit 1]; 

    
    //Test for insert operation
	@isTest
    Public static void addUserToGroupTest()
    {
        
        //Query the group members before insert
        List<GroupMember> gmsBefore = [SELECT UserOrGroupId,GroupId from GroupMember where GroupId =: g.Id];
        
        //Instantiated the User
        User vankai = UserTriggerHandlerTest.createUser(p.Id, 'test', 'vankai', true);
        
        test.StartTest();
        insert vankai;
        test.StopTest();            
        
        //Query the group members after insert
        List<GroupMember> gmsAfter = [SELECT UserOrGroupId,GroupId from GroupMember where GroupId =: g.Id];
        
        //Assertion
        system.assertEquals(gmsBefore.size()+1, gmsAfter.size(), 'User is not added to the group');
    }
    
    //Test for Update - Active user's profile updated from non salesforce administrator to salesforce administrator
    @isTest
    Public static void updateToSATest()
    {            
        User tenkai = UserTriggerHandlerTest.createUser(sUser.Id, 'test', 'tenkai', true);
        
        //Create new standard user record
        test.startTest();
        insert tenkai;
        test.stoptest();
               
        //Query the inserted the standard user tenkai
        User insertedTenkai = [select Id, ProfileId from User where Id=:tenkai.Id];
        
        //Change the profile to System Administrator
        insertedTenkai.ProfileId = p.Id;
        update insertedTenkai;
        
        //Query the groupmembers after changing the profile to system administrator
        List<GroupMember> gmAfterUpdateToSA = [SELECT UserOrGroupId from GroupMember where GroupId =: g.Id];
        
        Set<Id> userIdsSetAfter = new Set<Id>();
        for(GroupMember member : gmAfterUpdateToSA) 
        {
            userIdsSetAfter.add(member.UserOrGroupId);
        }
        
        //Assertion
        system.assertEquals(true, userIdsSetAfter.contains(insertedTenkai.Id), 'tenkai is not in Admins group');   
    }
    
    //Test for Update - Active user's profile updated from salesforce administrator to non salesforce administrator
    @isTest
    Public static void updateToNonSATest()
    {           
        User tenkai = UserTriggerHandlerTest.createUser(p.Id, 'test', 'tenkai', true);
        
        //Create new standard user record
        test.startTest();
        insert tenkai;
        test.stoptest();
              
        //Query the inserted the system administrator tenkai
        User insertedTenkai = [select Id, ProfileId from User where Id=:tenkai.Id];
        
        //Change the profile to standard user
        insertedTenkai.ProfileId = sUser.Id;
        update insertedTenkai;
        
        //Query the groupmembers after changing the profiel to standard user
        List<GroupMember> gmAfterUpdateTononSA = [SELECT UserOrGroupId from GroupMember where GroupId =: g.Id];
        
        Set<Id> userIdsSetAfter = new Set<Id>();
        for(GroupMember member : gmAfterUpdateTononSA) 
        {
            userIdsSetAfter.add(member.UserOrGroupId);
        }
        
        //Assertion
        system.assertEquals(false, userIdsSetAfter.contains(insertedTenkai.Id), 'tenkai is in Admins group');     
    }
    
    //Test for Update - active to inActive and profile is System Administrator
    @isTest
    Public static void UpdateToInactiveTest()
    {           
        User tenkai = UserTriggerHandlerTest.createUser(p.Id, 'test', 'tenkai', true);
        
        //Create new standard user record
        test.startTest();
        insert tenkai;
        test.stoptest();
            
        //Query the inserted the system administrator user tenkai
        User insertedTenkai = [select Id, ProfileId, IsActive  from User where Id=:tenkai.Id];
        
        //Change the status to inactive
        insertedTenkai.IsActive = false;
        update insertedTenkai;
        
        User updatedTenkai = [select Id,IsActive from User where id=:tenkai.Id];
        
        system.assert(true,updatedTenkai.IsActive);
        
        //Query the groupmembers after the update to inactive
        List<GroupMember> gmAfterUpdateToinActiveSA = [SELECT UserOrGroupId from GroupMember where GroupId =: g.Id];
        
        Set<Id> userIdsSetAfterinactive = new Set<Id>();
        for(GroupMember member : gmAfterUpdateToinActiveSA) 
        {
            userIdsSetAfterinactive.add(member.UserOrGroupId);
        }
        
        //Assertion
        system.assertEquals(false, userIdsSetAfterinactive.contains(insertedTenkai.Id), 'tenkai is in Admins group');
        
        /*
		//Query the inactive system administrator
        User inactiveTenkai = [select Id, ProfileId, IsActive  from User where Id=:tenkai.Id];
        //Change the status to active
        inactiveTenkai.IsActive = true;
        update inactiveTenkai;
        
        //Query the groupmembers after the update to Active
        List<GroupMember> gmAfterUpdateToActiveSA = [SELECT UserOrGroupId from GroupMember where GroupId =: g.Id];
        
        Set<Id> userIdsSetAfteractive = new Set<Id>();
        for(GroupMember member : gmAfterUpdateToActiveSA) 
        {
            userIdsSetAfteractive.add(member.UserOrGroupId);
        }
        
        //Assertion
        system.assertEquals(true, userIdsSetAfteractive.contains(inactiveTenkai.Id), 'tenkai is not in admins group');
        */        
    }
  
}