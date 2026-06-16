RSpec.describe EbayAPI, ".sell.stores.store.categories" do
  let(:client)   { described_class.new(**settings) }
  let(:scope)    { client.sell.stores.store }
  let(:settings) { yaml_fixture_file("settings.valid.yml") }
  let(:url)      { "https://api.ebay.com/sell/stores/v1/store/categories" }

  before  { stub_request(:get, url).to_return(response) }
  subject { scope.categories }

  context "success" do
    let(:response) do
      open_fixture_file "sell/stores/store/categories/success"
    end

    let(:expected) do
      yaml_fixture_file "sell/stores/store/categories/success.yml"
    end

    it "sends a request" do
      subject
      expect(a_request(:get, url)).to have_been_made
    end

    it "returns store categories" do
      expect(subject).to eq expected
    end
  end
end
