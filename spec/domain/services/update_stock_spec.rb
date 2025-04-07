require 'rails_helper'
require_relative '../../../app/domains/services/update_stock'

RSpec.describe DomainServices::UpdateStock do
  let(:repository) { double('IngredientRepository') }
  let(:service) { described_class.new(repository) }

  describe '#call' do
    let(:ingredient) { double('Ingredient', quantity: 10) }

    context 'when ingredient exists and has enough stock' do
      it 'updates the stock and returns updated ingredient' do
        expect(repository).to receive(:find).with(1).and_return(ingredient)
        expect(repository).to receive(:update).with(1, quantity: 5).and_return(:updated_ingredient)

        result = service.call(1, 5)
        expect(result).to eq(:updated_ingredient)
      end
    end

    context 'when ingredient does not exist' do
      it 'returns nil' do
        expect(repository).to receive(:find).with(1).and_return(nil)

        result = service.call(1, 5)
        expect(result).to be_nil
      end
    end

    context 'when not enough stock is available' do
      let(:ingredient) { double('Ingredient', quantity: 3) }

      it 'does not update and returns nil' do
        expect(repository).to receive(:find).with(1).and_return(ingredient)

        result = service.call(1, 5)
        expect(result).to be_nil
      end
    end

    context 'when quantity equals stock' do
      let(:ingredient) { double('Ingredient', quantity: 5) }

      it 'updates stock to zero' do
        expect(repository).to receive(:find).with(1).and_return(ingredient)
        expect(repository).to receive(:update).with(1, quantity: 0).and_return(:updated_ingredient)

        result = service.call(1, 5)
        expect(result).to eq(:updated_ingredient)
      end
    end
  end
end
