FactoryBot.define do
  factory :card do
    board
    content { Faker::Markdown.sandwich }
    visible { false }
    order { 1 }
  end
end
