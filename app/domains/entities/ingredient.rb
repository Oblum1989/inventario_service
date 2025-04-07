module DomainEntities
  class Ingredient
    attr_reader :id, :name, :unit, :quantity

    def initialize(id:, name:, unit:, quantity:)
      @id = id
      @name = name
      @unit = unit
      @quantity = quantity
    end

    def to_h
      {
        id: id,
        name: name,
        unit: unit,
        quantity: quantity.to_f
      }
    end
  end
end
