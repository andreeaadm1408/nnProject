trigger NN_CountryHandler on Country__c (after insert, after update) {
    if (Trigger.isAfter && (Trigger.isInsert || Trigger.isUpdate)) {
    	NN_CountryHandler.updateLeads(Trigger.new);
    }
}