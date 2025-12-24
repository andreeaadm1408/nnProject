public with sharing class NN_CountryService {

    public static void syncCountries() {

        HttpRequest request = new HttpRequest();
        API_Setting__mdt secret = API_Setting__mdt.getInstance('Country_Layer');
        request.setEndpoint('callout:Countrylayer/v2/all?access_key=' +
                secret.Value__c);
        request.setMethod('GET');

        Http http = new Http();
        HttpResponse response = http.send(request);

        if (response.getStatusCode() != 200) {
            throw new CalloutException('Country API failed. Exception: ' + response.getBody());
        } else if (String.isEmpty(response.getBody())) {
            throw new CalloutException('No countries received.');
        }
        upsertCountries(response.getBody());
    }

    private class ResponseWrapper {
        String name;
        String alpha2Code;
        String alpha3Code;
        String capital;
        String region;

        List<RegionalBloc> regionalBlocs;
    }
    class RegionalBloc {
        public String acronym;
        public String name;
    }

    private static void upsertCountries(String responseBody) {
        List<ResponseWrapper> responseCountries =
                (List<ResponseWrapper>) JSON.deserialize(responseBody, List<ResponseWrapper>.class);

        Map<String, Country__c> countryByAlpha2Code = getCountryByAlpha2Code();

        List<Country__c> countriesToUpsert = new List<Country__c>();
        for (ResponseWrapper countryWrapper : responseCountries) {
            Country__c country = countryByAlpha2Code.get(countryWrapper.alpha2Code);
            String payloadHash = EncodingUtil.convertToHex(Crypto.generateDigest('SHA1', Blob.valueOf(JSON.serialize(countryWrapper))));
            if (country == null || country.ApiHash__c != payloadHash) {
                countriesToUpsert.add(createCountryFromWrapper(countryWrapper, payloadHash));
            }
        }

        upsert countriesToUpsert Alpha2Code__c;
    }

    private static Country__c createCountryFromWrapper(ResponseWrapper countryWrapper, String payloadHash) {
        Country__c country = new Country__c();
        country.Name = countryWrapper.name;
        country.Alpha2Code__c = countryWrapper.alpha2Code;
        country.Alpha3Code__c = countryWrapper.alpha3Code;
        country.ApiHash__c = payloadHash;
        country.CapitalCity__c = countryWrapper.capital;
        country.Region__c = countryWrapper.region;
        Set<String> regionalBlocs = new Set<String>();

        if (countryWrapper.regionalBlocs != null && !countryWrapper.regionalBlocs.isEmpty()) {
            for (RegionalBloc regionalBloc : countryWrapper.regionalBlocs) {
                if (regionalBloc.acronym != null) {
                    regionalBlocs.add(regionalBloc.acronym);
                }
            }
            if (!regionalBlocs.isEmpty()) {
                country.Regional_Bloc__c = String.join(new List<String>(regionalBlocs), ';');
            }
        }

        return country;
    }

    private static Map<String, Country__c> getCountryByAlpha2Code() {
        Map<String, Country__c> countriesByAlpha2Code = new Map<String, Country__c>();
        List<Country__c> countries = [SELECT Id, Alpha2Code__c, ApiHash__c FROM Country__c];
        if (!countries.isEmpty()) {
            for (Country__c country : countries) {
                countriesByAlpha2Code.put(country.Alpha2Code__c, country);
            }
        }
        return countriesByAlpha2Code;
    }
}