FactoryBot.define do
  factory :user do
    username { Faker::Internet.username }
    email { Faker::Internet.email }
    password { "password123" }
    # password_confirmation { "password123" }

    trait :with_players do
      after(:create) do |user|
        create_list(:player, 2, user: user)
      end
    end
  end
end
