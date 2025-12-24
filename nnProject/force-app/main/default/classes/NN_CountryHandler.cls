public with sharing class NN_CountryHandler {

    public static void updateLeads(List<Country__c> countries) {
        Set<Id> changedCountriesIds = new Set<Id>();

        for (Country__c country : countries) {
            changedCountriesIds.add(country.Id);
        }
        if (!changedCountriesIds.isEmpty()) {
            NN_CountryHandler.updateLeadsFuture(new List<Id>(changedCountriesIds));
        }

    }

    public static Map<String, Country__c> getCountryByAlpha2Code(List<Id> countryIds) {
        Map<String, Country__c> countryByAlpha2Code = new Map<String, Country__c>();
        List<Country__c> countries = [
                SELECT Alpha2Code__c,Alpha3Code__c, Name, CapitalCity__c, Region__c, Regional_Bloc__c
                FROM Country__c
                WHERE Id IN :countryIds
        ];
        for (Country__c country : countries) {
            countryByAlpha2Code.put(country.Alpha2Code__c, country);
        }
        return countryByAlpha2Code;
    }

    public static List<Lead> getRelatedLeads(List<String> alpha2Codes) {
        return [
                SELECT Id, CountryCode
                FROM Lead
                WHERE CountryCode IN :alpha2Codes
        ];
    }

    @future
    public static void updateLeadsFuture(List<Id> countryIds) {
        Map<String, Country__c> countryMap = getCountryByAlpha2Code(countryIds);
        List<Lead> leadsToUpdate = getRelatedLeads(new List<String>(countryMap.keySet()));
        if (leadsToUpdate.isEmpty()) return;

        for (Lead leadRecord : leadsToUpdate) {
            Country__c country = countryMap.get(leadRecord.CountryCode);
            leadRecord.CountryAlpha3Code__c = country.Alpha3Code__c;
            leadRecord.CountryCapitalCity__c = country.CapitalCity__c;
            leadRecord.CountryRegion__c = country.Region__c;
        }

        if (!leadsToUpdate.isEmpty()) {
            update leadsToUpdate;
        }
    }
}