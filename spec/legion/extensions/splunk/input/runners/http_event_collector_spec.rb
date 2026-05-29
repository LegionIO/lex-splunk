# frozen_string_literal: true

RSpec.describe Legion::Extensions::Splunk::Input::Runners::HttpEventCollector do
  let(:test_obj) { Object.new.extend(described_class) }
  let(:mock_conn) { instance_double(Faraday::Connection) }

  before do
    allow(test_obj).to receive(:connection).and_return(mock_conn)
  end

  describe '#list_hec_tokens' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'entry' => [{ 'name' => 'http' }], 'paging' => {} }) }

    it 'gets HEC token list' do
      allow(mock_conn).to receive(:get)
        .with('/services/data/inputs/http')
        .and_return(mock_response)

      result = test_obj.list_hec_tokens
      expect(result[:result]).to eq([{ 'name' => 'http' }])
    end
  end

  describe '#create_hec_token' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'name' => 'my_token' }) }

    it 'creates a new HEC token' do
      allow(mock_conn).to receive(:post)
        .with('/services/data/inputs/http', { name: 'my_token' })
        .and_return(mock_response)

      result = test_obj.create_hec_token(name: 'my_token')
      expect(result[:result]).to eq({ 'name' => 'my_token' })
    end
  end

  describe '#delete_hec_token' do
    let(:mock_response) { instance_double(Faraday::Response, body: {}) }

    it 'deletes a HEC token' do
      allow(mock_conn).to receive(:delete)
        .with('/services/data/inputs/http/old_token')
        .and_return(mock_response)

      result = test_obj.delete_hec_token(name: 'old_token')
      expect(result[:result]).to eq({})
    end
  end
end
