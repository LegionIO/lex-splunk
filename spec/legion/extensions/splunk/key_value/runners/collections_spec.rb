# frozen_string_literal: true

RSpec.describe Legion::Extensions::Splunk::KeyValue::Runners::Collections do
  let(:test_obj) { Object.new.extend(described_class) }
  let(:mock_conn) { instance_double(Faraday::Connection) }
  let(:mock_response) { instance_double(Faraday::Response, body: { 'entry' => [{ 'name' => 'test_col' }], 'paging' => {} }) }

  before do
    allow(test_obj).to receive(:connection).and_return(mock_conn)
  end

  describe '#list_collections' do
    it 'gets collections config for owner/app namespace' do
      allow(mock_conn).to receive(:get)
        .with('/servicesNS/nobody/search/storage/collections/config')
        .and_return(mock_response)

      result = test_obj.list_collections(owner: 'nobody', app: 'search')
      expect(result[:result]).to eq([{ 'name' => 'test_col' }])
    end
  end

  describe '#create_collection' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'name' => 'new_col' }) }

    it 'posts a new collection' do
      allow(mock_conn).to receive(:post)
        .with('/servicesNS/nobody/search/storage/collections/config', { name: 'new_col' })
        .and_return(mock_response)

      result = test_obj.create_collection(owner: 'nobody', app: 'search', name: 'new_col')
      expect(result[:result]).to eq({ 'name' => 'new_col' })
    end
  end

  describe '#delete_collection' do
    let(:mock_response) { instance_double(Faraday::Response, body: {}) }

    it 'deletes a collection' do
      allow(mock_conn).to receive(:delete)
        .with('/servicesNS/nobody/search/storage/collections/config/old_col')
        .and_return(mock_response)

      result = test_obj.delete_collection(owner: 'nobody', app: 'search', collection: 'old_col')
      expect(result[:result]).to eq({})
    end
  end
end
