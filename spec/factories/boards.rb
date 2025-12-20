FactoryBot.define do
  factory :board do
    name { Faker::Game.title }
  end
end
