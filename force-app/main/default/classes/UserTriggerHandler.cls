public class UserTriggerHandler 
{
    //Query the Admins group record
    Public static Group adminsGroup = [Select Id, Name from Group where Name = 'Admins' Limit 1];
        
    //Query the System Adminsrator profile
    Public static Profile systemAdminprofile = [Select Id from Profile where Name = 'System Administrator' limit 1];
    
    //Method on insert
	public static void addUserToGroupOninsert(List<User> newUsers)
    {      
        //Create group members list for final insert
        List<GroupMember> groupMembers = new List<GroupMember>();
        
        //Loop each user from trigger.new            
        for(User eachUser:newUsers)
        {
            if(eachUser.IsActive && eachUser.ProfileId == systemAdminprofile.Id)
            {
                GroupMember gm = new GroupMember();
                gm.GroupId = adminsGroup.Id;
                gm.UserOrGroupId = eachUser.Id;
                
                groupMembers.add(gm); 
            }
                
        }
        
        if(groupMembers.size()>0)
            insert groupMembers;        
    }
    
    //Method on Update
    Public static void addUserToGroupOnUpdate(List<User>newValues, Map<Id, User>oldValues)
    {
        List<GroupMember> existingGroupMembers = [SELECT Id, GroupId, UserOrGroupId from GroupMember where GroupId =:adminsGroup.Id];
        List<GroupMember> groupMembersToAdd = new List<GroupMember>();
        List<GroupMember> groupMembersToDelete = new List<GroupMember>();
        set<Id>usersAsGroupMembers = new set<Id>();
        
        for(User eachUpdatedUser:newValues)
        {
            // when the user is active and profile is changed
            if(eachUpdatedUser.IsActive == true )
            {
                if(eachUpdatedUser.ProfileId == systemAdminprofile.Id && oldValues.get(eachUpdatedUser.Id).ProfileId != systemAdminprofile.Id)
                {
                    //add the user to Admins group
                    groupMembersToAdd.add(new GroupMember(GroupId = adminsGroup.Id, UserOrGroupId = eachUpdatedUser.Id));
                }
                if(eachUpdatedUser.ProfileId != systemAdminprofile.Id && oldValues.get(eachUpdatedUser.Id).ProfileId == systemAdminprofile.Id)
                {
                    //Delete the user from Admins group
                    usersAsGroupMembers.add(eachUpdatedUser.Id);
                }
                    
            }
            //When the user has System Administrator profile and is changed status
            else if(eachUpdatedUser.ProfileId == systemAdminprofile.Id)
            	{
                	if(eachUpdatedUser.IsActive == true && oldValues.get(eachUpdatedUser.Id).IsActive == false)
                    {
                        //add the user to Admins group
                    	groupMembersToAdd.add(new GroupMember(GroupId = adminsGroup.Id, UserOrGroupId = eachUpdatedUser.Id));
                    }
                    if(eachUpdatedUser.IsActive == false && oldValues.get(eachUpdatedUser.Id).IsActive == true)
                    {
                        //Delete the user from Admins group
                    	usersAsGroupMembers.add(eachUpdatedUser.Id);
                    }
            	}   
        }
        
		for(GroupMember gm:existingGroupMembers)
        {
            if(usersAsGroupMembers.contains(gm.UserOrGroupId))
            {
                groupMembersToDelete.add(gm);
            }
        }
        
       
        insert groupMembersToAdd;
		delete groupMembersToDelete;        
    }
}