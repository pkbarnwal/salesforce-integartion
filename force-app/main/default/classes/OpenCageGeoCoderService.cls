public with sharing class OpenCageGeoCoderService {
    public static void reverseGeoCodig(String accountId) {    //arguments received
         // step 0 get the Latitude and longitude for given account
           Account accRecord = [SELECT Id, Location__Latitude__s, Location__Longitude__s 
                                 FROM 
                                     Account 
                                 WHERE 
                                     Id =: accountId 
                                     AND Location__Latitude__s != null
                                     AND Location__Longitude__s != null
                                 LIMIT 1];

        String queryParams = accRecord.Location__Latitude__s+','+accRecord.Location__Longitude__s;
        String url = System.Label.OpenCage_API_URL+'?key='+System.Label.OpenCage_API_Key+
                                '&q='+queryParams+'&pretty=1';

        /* Callout Only */
      /*  Step 1 - Prepare the Request */
      HttpRequest httpReq = new HttpRequest();
      /* Step 1.1 - Set the Header*/
      //Create Custom Label in Salesforce  for OpenCage Url and OpenCage Api Key 

      httpReq.setEndPoint(System.Label.OpenCage_API_URL+'?key='+System.Label.OpenCage_API_Key+
                                '&q=52.5432379%2C+13.4142133&pretty=1');

      /* Step 1.2 -Set the Method*/
      httpReq.setMethod('GET'); //GET,POST,PUT,DELETE,PATCH
      /*Setpe 1.3 -Set the Header*/
      httpReq.setHeader('Content-Type','application/json');
      httpReq.setHeader('Accept','application/json'); //JSON, XML, Text,
      /* Step 2 - Send the Request */
      Http http = new Http();

      try{
         HttpResponse httpRes = http.send(httpReq);
         String responseBody = httpRes.getBody();
         Integer statusCode = httpRes.getStatusCode();
         String status = httpRes.getStatus();
          /* Step 3 - Print the Information */
         /*getStatus(),getStatuscode(),getBody(),getBodyAsBlob(),getBodyAsDocument(),
           getBodyAsXml(),getHeader()
        */
        System.System.debug('The Respnse from Opencage GeoCoder API'+statusCode);
         System.debug('The Respnse from Opencage GeoCoder API'+status);
         System.debug('The Respnse from Opencage GeoCoder API'+responseBody);
       }catch(System.CalloutException calloutEx){
           if(String.valueOf(calloutEx).startsWith('System.CalloutException: Unauthorized endpoint')){
            //Remote Error
               System.debug('Remote Site Setting has not Added');
           }
       }catch(System.Exception ex){

      }
      
    }
}