@RestResource(urlMapping='/Cases/*')
global class CaseManager 
{
@HttpGet
    global static case getCaseById()
    {
        RestRequest request = RestContext.request;
        String caseId = request.requestURI.substring(request.requestURI.lastIndexOf('/')+1);
        Case requestedCase = [SELECT CaseNumber, Subject,Status from Case where Id =: caseId];
        system.debug(+requestedCase);
        return requestedCase;
    }
    
@HttpPost
    global static Id createCase(String subj, String sta, String ori, String pri)
    {
    	Case thisCase = new case(Subject=subj,Status=sta,origin=ori,Priority=pri);
        insert thisCase;
        return thisCase.Id;        
    }
    
@HttpDelete
    global static void deleteCase()
    {
        RestRequest request = RestContext.request;
        String caseId = request.requestURI.substring(request.requestURI.lastIndexOf('/')+1);
        Case requestedCase = [SELECT Id from Case where Id =: caseId];
        delete requestedCase;
    }
    
@HttpPut
    global static Id upsertCase(String sub, String sta, String pri, String ori, String id)
    {
        Case thisCase = new case(Id=id, Subject=sub,Status=sta,Origin=ori,Priority=pri);
        upsert thisCase;
        return thisCase.Id;
    }
    
@HttpPatch
    global static case patchCase()
    {
        RestRequest request = RestContext.request;
        String caseId = request.requestURI.substring(request.requestURI.lastIndexOf('/')+1);
        Case c = [SELECT Id,CaseNumber,Subject,Status,Priority, Origin from Case where Id =: caseId];
        Map<string, Object> params = (Map<string, Object>) JSON.deserializeUntyped(request.requestbody.tostring());
        system.debug(+params);
        for(String fieldName:params.keySet())
        {
            c.put(fieldName,params.get(fieldName));
        }
        update c;
        system.debug(+c);
        return c;
    }
}