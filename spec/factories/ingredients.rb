FactoryBot.define do
  factory :ingredient do
    name { Faker::Food.ingredient }
    unit { %w[grams liters units].sample }
    quantity { rand(1..100) }
  end
end
