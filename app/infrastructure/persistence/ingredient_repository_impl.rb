require_relative "../../domains/entities/ingredient"


module Persistence
  class IngredientRepositoryImpl
    def all
      Ingredient.all.map { |i| to_entity(i) }
    end

    def find(id)
      record = Ingredient.find_by(id: id)
      record && to_entity(record)
    end

    def create(params)
      Ingredient.create(params)
    end

    def update(id, params)
      record = Ingredient.find_by(id: id)
      return unless record

      record.update(params)
      to_entity(record)
    end

    def destroy(id)
      Ingredient.find_by(id: id)&.destroy
    end

    private

    def to_entity(record)
      DomainEntities::Ingredient.new(
        id: record.id,
        name: record.name,
        unit: record.unit,
        quantity: record.quantity
      )
    end
  end
end
