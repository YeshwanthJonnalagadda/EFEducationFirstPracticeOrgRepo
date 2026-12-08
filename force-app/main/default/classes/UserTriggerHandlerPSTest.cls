@isTest
public class UserTriggerHandlerPSTest {
    public static User createUser(String fName, String lName, String alias, Profile profile) {
        User usr = new User(LastName = lName,
                            FirstName = fName,
                            Alias = alias,
                            Email = fName + '.' + lName + '@gmail.com',
                            Username = 'test.user444@gmail.com',
                            ProfileId = profile.id,
                            TimeZoneSidKey = 'America/Los_Angeles',
                            LanguageLocaleKey = 'en_US',
                            EmailEncodingKey = 'UTF-8',
                            LocaleSidKey = 'en_US'
                           );
        
        return usr;
    }

        // Create a new user with profile "Custom: Sales Profile"
        // Verify that after insertion of the user, a permission set assignment record should be created 
        // with 'Sales_User_Permissions' permission set and inserted User as the assignee.
        @isTest
        public static void test_afterInsert_validProfile() {
            Profile profile = [SELECT Id FROM Profile WHERE Name = 'Sales Profile' LIMIT 1];
            User newUser = UserTriggerHandlerPSTest.createUser('Test', 'User444', 'tusr', profile);
            
            Test.startTest();
                insert newUser;
            Test.stopTest();

            PermissionSet ps = [SELECT Id FROM PermissionSet WHERE Name = 'Sales_User_Permissions' LIMIT 1];      
            // Verify that permission set should be assigned to the user
            List<PermissionSetAssignment> psa = [SELECT Id FROM PermissionSetAssignment WHERE PermissionSetId = :ps.Id AND AssigneeId = :newUser.Id];
            System.assertEquals(1, psa.size(), 'Permission set records are not as expected.');
        }
}