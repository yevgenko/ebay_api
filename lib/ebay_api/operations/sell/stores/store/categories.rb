class EbayAPI
  scope :sell do
    scope :stores do
      scope :store do
        # @see https://developer.ebay.com/api-docs/sell/stores/resources/store/methods/getStoreCategories
        operation :categories do
          path  { "/categories" }
          http_method :get
        end
      end
    end
  end
end
