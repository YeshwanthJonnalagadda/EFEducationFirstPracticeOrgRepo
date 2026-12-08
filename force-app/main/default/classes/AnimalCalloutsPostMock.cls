@isTest
global class AnimalCalloutsPostMock implements HttpCalloutMock 
{
    // Implement this interface method
    global HttpResponse respond(HttpRequest request)
    {
        //Create a fake response
        HttpResponse response = new HttpResponse();
        response.setHeader('Content-Type', 'application/json;charset=UTF-8');
        response.setBody('{"animals": ["majestic badger", "fluffy bunny", "scary bear", "chicken", "mighty moose"]}');
        response.setStatusCode(200);

        return response;
    }
}