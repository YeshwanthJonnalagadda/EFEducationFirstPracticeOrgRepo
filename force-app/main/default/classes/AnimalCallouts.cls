public class AnimalCallouts 
{
    public static HttpResponse makeGetCallout() 
    {
        //Initiate the Http request
        Http http = new Http();
        //Setup the request properties
        HttpRequest request = new HttpRequest();
        request.setEndPoint('https://th-apex-http-callout.herokuapp.com/animals');
        request.setMethod('GET');
        //Send the request
        HttpResponse response = http.send(request);
        //Check the request status
        if(response.getStatusCode() == 200)
        {
            system.debug(response.getBody());
            //Deserialize the JSON
            Map<String, Object> results = (Map<string, object>)JSON.deserializeUntyped(response.getBody());
            system.debug(results);
            //Cast the values in the 'results' key to a list
            List<Object> animals = (List<Object>) results.get('animals');
            for(Object animal:animals)
            {
                system.debug(animal);
            }
        }
        return response;
    }

    public static HttpResponse makePostCallout()
    {
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        request.setBody('{"name":"mighty moose"}');

        HttpResponse response = http.send(request);
        if(response.getStatusCode() != 201)
        {
            system.debug('status code '+response.getStatusCode()+' is not expected');
        }
        else 
        {
            system.debug(response.getBody());
        }

        return response;
    }
}