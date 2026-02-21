public with sharing class PS_CurrencyApiService {
    public static void getExchangeRates() {
        /* Callout Only */
      /*  Step 1 - Prepare the Request */
      HttpRequest httpReq = new HttpRequest();
      /* Step 1.1 - Set the Header*/
      httpReq.setEndPoint('https://open.er-api.com/v6/latest/USD');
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

         System.System.debug('The Respnse from Currency API'+statusCode);
         System.debug('The Respnse from Currency API'+status);
         System.debug('The Respnse from Currency API'+responseBody);
       }catch(System.CalloutException calloutEx){
           if(String.valueOf(calloutEx).startsWith('System.CalloutException: Unauthorized endpoint')){
            //Remote Error
               System.debug('Remote Site Setting has not Added');
           }
       }catch(System.Exception ex){

      }
      
     
      
    }
}