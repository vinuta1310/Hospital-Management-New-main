require "benchmark"

namespace :hospitals do
  desc "Create 30 Lakh hospitals"

  task create: :environment do
    batch_size = 2_000
    total_records = 3_000_000

      time = Benchmark.realtime do
        (total_records / batch_size).times do |i|
          hospitals = []

          batch_size.times do
            hospitals << Hospital.new(
              name: "#{Faker::Address.city} Hospital",
              address: Faker::Address.full_address,
              admin_email: Faker::Internet.unique.email
            )
          end

          batch_time = Benchmark.realtime do
            Hospital.import(hospitals)
          end

          puts "Batch #{i + 1}: #{batch_size} records imported in #{batch_time.round(2)} seconds"
        end
      end

    puts "Finished creating #{total_records} hospitals"
    puts "Time taken: #{time.round(2)} seconds"
  end
end
