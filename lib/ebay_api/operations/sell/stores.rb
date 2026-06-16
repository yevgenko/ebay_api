#
# Sell Stores API
#
class EbayAPI
  scope :sell do
    scope :stores do
      path { "stores/v#{EbayAPI::SELL_STORES_VERSION[/^\d+/]}" }

      require_relative "stores/store"
    end
  end
end
