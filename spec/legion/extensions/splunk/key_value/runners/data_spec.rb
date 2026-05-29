# frozen_string_literal: true

RSpec.describe Legion::Extensions::Splunk::KeyValue::Runners::Data do
  let(:test_obj) { Object.new.extend(described_class) }
  let(:mock_conn) { instance_double(Faraday::Connection) }

  before do
    allow(test_obj).to receive(:connection).and_return(mock_conn)
  end

  describe '#list_records' do
    let(:mock_response) { instance_double(Faraday::Response, body: [{ '_key' => '1', 'name' => 'test' }]) }

    it 'gets records from a collection' do
      allow(mock_conn).to receive(:get)
        .with('/servicesNS/nobody/search/storage/collections/data/my_col')
        .and_return(mock_response)

      result = test_obj.list_records(owner: 'nobody', app: 'search', collection: 'my_col')
      expect(result[:result]).to eq([{ '_key' => '1', 'name' => 'test' }])
    end
  end

  describe '#create_record' do
    let(:mock_response) { instance_double(Faraday::Response, body: { '_key' => '2' }) }

    it 'posts a new record' do
      allow(mock_conn).to receive(:post)
        .with('/servicesNS/nobody/search/storage/collections/data/my_col', { name: 'new' })
        .and_return(mock_response)

      result = test_obj.create_record(owner: 'nobody', app: 'search', collection: 'my_col', data: { name: 'new' })
      expect(result[:result]).to eq({ '_key' => '2' })
    end
  end

  describe '#delete_record' do
    let(:mock_response) { instance_double(Faraday::Response, body: {}) }

    it 'deletes a specific record' do
      allow(mock_conn).to receive(:delete)
        .with('/servicesNS/nobody/search/storage/collections/data/my_col/abc')
        .and_return(mock_response)

      result = test_obj.delete_record(owner: 'nobody', app: 'search', collection: 'my_col', id: 'abc')
      expect(result[:result]).to eq({})
    end
  end
end
