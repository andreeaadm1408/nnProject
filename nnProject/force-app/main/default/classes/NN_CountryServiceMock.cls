@IsTest
global class NN_CountryServiceMock implements HttpCalloutMock {

    global HTTPResponse respond(HTTPRequest req) {
        HttpResponse response = new HttpResponse();
        response.setStatusCode(200);

        // Example JSON returned by CountryLayer API
        response.setBody('[' +
                '{' +
                '"name":"Romania",' +
                '"alpha2Code":"RO",' +
                '"alpha3Code":"ROU",' +
                '"capital":"Bucharest",' +
                '"region":"Europe",' +
                '"regionalBlocs":[{"acronym":"EU"}]' +
                '},' +
                '{' +
                '"name":"France",' +
                '"alpha2Code":"FR",' +
                '"alpha3Code":"FRA",' +
                '"capital":"Paris",' +
                '"region":"Europe",' +
                '"regionalBlocs":[{"acronym":"EU"}]' +
                '},' +
                '{' +
                '"name":"Germany",' +
                '"alpha2Code":"DE",' +
                '"alpha3Code":"DEU",' +
                '"capital":"Berlin",' +
                '"region":"Europe",' +
                '"regionalBlocs":[{"acronym":"EU"}]' +
                '}' +
                ']');

        return response;
    }
}