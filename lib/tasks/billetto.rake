namespace :billetto do
    desc "Import latest public events from Billetto"
    task import: :environment do
      ImportBillettoEventsJob.perform_now(limit: 100) #run in batch of 50 instead of getting all
    end
  end
  