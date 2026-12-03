FactoryBot.define do
  factory :ceremony do
    sequence(:year) { |n| 2030 + n }
    nominations_date { year ? Date.new(year, 1, 15) : nil }
    ceremony_date { year ? Date.new(year, 3, 15) : nil }
  end
end
