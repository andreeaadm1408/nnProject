global class NN_CountrySyncScheduler implements Schedulable {

    global void execute(SchedulableContext sc) {
        System.enqueueJob(new NN_CountrySyncQueueable());
    }
}