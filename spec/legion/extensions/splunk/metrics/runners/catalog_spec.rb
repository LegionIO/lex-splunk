# frozen_string_literal: true

RSpec.describe Legion::Extensions::Splunk::Metrics::Runners::Catalog do
  let(:test_obj) { Object.new.extend(described_class) }
  let(:mock_conn) { instance_double(Faraday::Connection) }

  before do
    allow(test_obj).to receive(:connection).and_return(mock_conn)
  end

  describe '#list_metrics' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'entry' => [{ 'name' => 'cpu.usage' }], 'paging' => {} }) }

    it 'gets metrics catalog' do
      allow(mock_conn).to receive(:get)
        .with('/services/catalog/metricstore/metrics')
        .and_return(mock_response)

      result = test_obj.list_metrics
      expect(result[:result]).to eq([{ 'name' => 'cpu.usage' }])
    end
  end

  describe '#list_dimensions' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'entry' => [{ 'name' => 'host' }], 'paging' => {} }) }

    it 'gets dimensions' do
      allow(mock_conn).to receive(:get)
        .with('/services/catalog/metricstore/dimensions')
        .and_return(mock_response)

      result = test_obj.list_dimensions
      expect(result[:result]).to eq([{ 'name' => 'host' }])
    end
  end

  describe '#get_dimension_values' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'entry' => [{ 'value' => 'srv1' }], 'paging' => {} }) }

    it 'gets values for a dimension' do
      allow(mock_conn).to receive(:get)
        .with('/services/catalog/metricstore/dimensions/host/values')
        .and_return(mock_response)

      result = test_obj.get_dimension_values(name: 'host')
      expect(result[:result]).to eq([{ 'value' => 'srv1' }])
    end
  end
end
