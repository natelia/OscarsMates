FactoryBot.define do
  factory :feedback_message do
    kind { :bug_report }
    email { 'mate@example.com' }
    message { 'a' * 100 }
    user { nil }
  end
end
