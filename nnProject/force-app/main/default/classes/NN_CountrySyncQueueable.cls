public class NN_CountrySyncQueueable implements Queueable, Database.AllowsCallouts {
    public void execute(QueueableContext context) {
        NN_CountryService.syncCountries();
    }
}