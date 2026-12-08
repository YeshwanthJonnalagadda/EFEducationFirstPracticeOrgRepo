@isTest
public class CaseManagerTest 
{
    //Helper Method
    //Create test case record.
    Public Static Id createCase()
    {
        Case c = new case();
        c.Status = 'New';
        c.Priority = 'High';
        c.Origin = 'Email';
        c.Subject = 'This is a test class for rest service';

        insert c;
        return c.Id;
    }

	@isTest
    public static void testGetCaseById()
    {
        //Invoke the createCase method
        Id recordId = createCase();
        //Set up the request properties
        RestRequest request = new RestRequest();
        request.requestURI = 'https://efeducationfirst-dev-ed.develop.my.salesforce.com/services/apexrest/Cases/'+ recordId;
        request.httpMethod = 'Get';
        RestContext.request = request;
        //Call the method to test
        Case thisCase = CaseManager.getCaseById();
        //Assertion
        system.assertEquals('This is a test class for rest service', thisCase.Subject, 'Subject of the actual is not matched with expected');
    }

    @isTest
    public static void testCreateCase()
    {
        //call the method to test
        Id createCaseId = CaseManager.createCase('This is a test case record', 'Open', 'Email', 'Medium');
        //Query the created case
        Case c = [SELECT Id, Subject from Case where Id =:createCaseId];
        //Assertion
        system.assertEquals('This is a test case record', c.Subject, 'Actual and Expected does not match');
    }

    @isTest
    public static void testDeleteCase()
    {
        //Invoke the createCase method
        Id recordId = createCase();
        //Set up the request properties
        RestRequest request = new RestRequest();
        request.requestURI = 'https://efeducationfirst-dev-ed.develop.my.salesforce.com/services/apexrest/Cases/'+ recordId;
        request.httpMethod = 'Delete';
        RestContext.request = request;
        //Call the method to test
        CaseManager.deleteCase();
        List<Case> cases = [SELECT Id from Case where Id=:recordId];
        //Assertion
        system.assertEquals(0, cases.size(), 'List size is not zero');
    }

    @isTest
    public static void testUpsertCase()
    {
        //1.insert new case record.
        //Call the method to test
        Id caseId = CaseManager.upsertCase('This is upsert test','New','Low','Email',Null);
        Case c = [SELECT Id,Subject from Case where Id=:caseId];
        //Assertion
        system.assertEquals('This is upsert test', c.Subject);

        //2.Update inserted case.
        CaseManager.upsertCase('This is upsert test','New','High','Email',c.Id);
        Case updatedCase = [SELECT Id,Priority from Case where Id=:c.Id];
        //Assertion
        system.assertEquals('High', updatedCase.Priority);
    }

    @isTest
    public static void testPatchCase()
    {
        //Invoke createCase helper method
        Id caseId = createCase();
        //Setup the request properties
        RestRequest request = new RestRequest();
        request.requestURI = 'https://efeducationfirst-dev-ed.develop.my.salesforce.com/services/apexrest/Cases/'+caseId;
        request.httpMethod = 'Patch';
        request.requestBody = Blob.valueOf('{"Priority":"Low"}');
        RestContext.request = request;
        //Call the method to test
        Case c = CaseManager.patchCase();
        //Assertion
        system.assertEquals('Low', c.Priority);
    }
}