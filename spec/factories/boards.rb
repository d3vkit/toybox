FactoryBot.define do
  factory :board do
    name { Faker::Game.title }
    association :game
  end
end
