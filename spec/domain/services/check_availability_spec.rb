require 'rails_helper'
require_relative '../../../app/domains/services/check_availability'

RSpec.describe DomainServices::CheckAvailability do
  let(:repository) { double("IngredientRepository") }
  let(:service) { described_class.new(repository) }

  describe "#call" do
    it "returns true when there is enough quantity" do
      ingredient = double("Ingredient", quantity: 10.0)
      expect(repository).to receive(:find).with(1).and_return(ingredient)

      result = service.call(1, 5.0)
      expect(result).to be true
    end

    it "returns false when not enough quantity" do
      ingredient = double("Ingredient", quantity: 2.0)
      expect(repository).to receive(:find).with(1).and_return(ingredient)

      result = service.call(1, 5.0)
      expect(result).to be false
    end

    it "returns false when ingredient not found" do
      expect(repository).to receive(:find).with(1).and_return(nil)

      result = service.call(1, 5.0)
      expect(result).to be false
    end
  end
end
