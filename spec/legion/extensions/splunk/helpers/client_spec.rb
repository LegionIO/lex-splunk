# frozen_string_literal: true

RSpec.describe Legion::Extensions::Splunk::Helpers::Client do
  let(:test_obj) { Object.new.extend(described_class) }

  describe '#connection' do
    it 'builds a Faraday connection with default settings' do
      conn = test_obj.connection(verify_ssl: false)
      expect(conn).to be_a(Faraday::Connection)
      expect(conn.url_prefix.to_s).to eq('https://localhost:8089/')
    end

    it 'uses custom host/port/scheme' do
      conn = test_obj.connection(host: 'splunk.example.com', port: 8443, scheme: 'https', verify_ssl: false)
      expect(conn.url_prefix.to_s).to eq('https://splunk.example.com:8443/')
    end

    it 'sets output_mode=json param' do
      conn = test_obj.connection(verify_ssl: false)
      expect(conn.params[:output_mode]).to eq('json')
    end

    it 'sets bearer token when token provided' do
      conn = test_obj.connection(token: 'abc123', verify_ssl: false)
      expect(conn.headers['Authorization']).to eq('Bearer abc123')
    end
  end
end
