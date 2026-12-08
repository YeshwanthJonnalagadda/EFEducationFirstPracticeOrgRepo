@isTest
public class AnimalCalloutsTest
{
    @isTest
    public static void testPostCallout()
    {
        test.setmock(HttpCalloutMock.class, new AnimalCalloutsPostMock());
        HttpResponse res = AnimalCallouts.makePostCallout();

        //Verify that received response contains fake values
        String contentType = res.getHeader('Content-Type');
        assert.isTrue(contentType == 'application/json;charset=UTF-8');

        
        String actualValue = res.getBody();
        system.assertEquals('{"animals": ["majestic badger", "fluffy bunny", "scary bear", "chicken", "mighty moose"]}', actualValue);
        system.assertEquals(200, res.getStatusCode());
    }

    @isTest
    public static void testGetCallout()
    {
        test.setMock(HttpCalloutMock.class, new AnimalCalloutsGetMock());
        HttpResponse res = AnimalCallouts.makeGetCallout();

        //Verify the fake response is returned
        system.assertEquals(200, res.getStatusCode());
        String actualValue = res.getBody();
        system.assertEquals('{"animals" : ["majestic badger","fluffy bunny","scary bear","chicken"]}', actualValue);
    }
}