trigger NN_LeadTrigger on Lead (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
    	NN_LeadHandler.populateCountryInfo(Trigger.new, Trigger.oldMap);
    }
}