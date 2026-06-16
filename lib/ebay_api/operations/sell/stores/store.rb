class EbayAPI
  scope :sell do
    scope :stores do
      scope :store do
        path { "store" }

        require_relative "store/categories"
      end
    end
  end
end
