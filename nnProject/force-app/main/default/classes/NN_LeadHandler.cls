public with sharing class NN_LeadHandler {

    public static void populateCountryInfo(List<Lead> leads, Map<Id, Lead> oldMap) {

        Map<String, List<Lead>> leadsByCountryCode = new Map<String, List<Lead>>();
        for(Lead leadRecord : leads){
            Lead oldLead = (oldMap != null) ? oldMap.get(leadRecord.Id) : null;
            if(String.isEmpty(leadRecord.CountryCode)) continue;
            if(oldLead == null || oldLead.CountryCode != leadRecord.CountryCode){
                List<Lead> leadsCC = leadsByCountryCode.get(leadRecord.CountryCode);
                if(leadsCC == null){
                    leadsCC = new List<Lead>();
                }
                leadsCC.add(leadRecord);
                leadsByCountryCode.put(leadRecord.CountryCode, leadsCC);
            }
        }

        if(leadsByCountryCode.isEmpty()) return;

        List<Country__c> countries = [SELECT Id, Alpha2Code__c, Alpha3Code__c, CapitalCity__c, Region__c FROM Country__c WHERE Alpha2Code__c IN : leadsByCountryCode.keyset()];
        if(leadsByCountryCode.isEmpty()) return;

        for(Country__c country : countries){
            List<Lead> relatedLeads = leadsByCountryCode.get(country.Alpha2Code__c);
            for(Lead leadRecord : leads){
                leadRecord.CountryAlpha3Code__c = country.Alpha3Code__c;
                leadRecord.CountryCapitalCity__c = country.CapitalCity__c;
                leadRecord.CountryRegion__c = country.Region__c;
            }
        }
    }

}