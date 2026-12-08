public class UserTriggerHandlerPS implements Queueable {
    public List<User> newUsers;
    public UserTriggerHandlerPS(List<User>newUsers){
        this.newUsers = newUsers;
    }

    public void execute(QueueableContext context) {

        Profile salesProfile = [SELECT Id FROM Profile WHERE Name = 'Sales Profile'];
        PermissionSet salesPermissionSet = [SELECT Id FROM PermissionSet WHERE Name = 'Sales_User_Permissions']; 
        List<PermissionSetAssignment> newPSAs = new List<PermissionSetAssignment>();
        for(User eachUser:newUsers){
            if(eachUser.ProfileId == salesProfile.Id){
                PermissionSetAssignment psa = new PermissionSetAssignment();
                psa.AssigneeId = eachUser.id;
                psa.PermissionSetId = salesPermissionSet.Id;
                newPSAs.add(psa);
            }
        }
        if(newPSAs.size()>0){
            insert newPSAs;
        }
    }
}