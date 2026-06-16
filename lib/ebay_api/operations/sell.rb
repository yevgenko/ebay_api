#
# Sell API
#
class EbayAPI
  scope :sell do
    path "sell"

    require_relative "sell/account"
    require_relative "sell/inventory"
    require_relative "sell/marketing"
    require_relative "sell/metadata"
    require_relative "sell/stores"
  end
end
