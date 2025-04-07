module Repositories
  class IngredientRepository
    def all
      raise NotImplementedError
    end

    def find(id)
      raise NotImplementedError
    end

    def create(attrs)
      raise NotImplementedError
    end

    def update(id, attrs)
      raise NotImplementedError
    end

    def destroy(id)
      raise NotImplementedError
    end
  end
end
