# frozen_string_literal: true

RSpec.describe Legion::Extensions::Splunk::Output::Runners::TcpServer do
  let(:test_obj) { Object.new.extend(described_class) }
  let(:mock_conn) { instance_double(Faraday::Connection) }

  before do
    allow(test_obj).to receive(:connection).and_return(mock_conn)
  end

  describe '#list_tcp_servers' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'entry' => [{ 'name' => 'fwd1:9997' }], 'paging' => {} }) }

    it 'lists forwarded servers' do
      allow(mock_conn).to receive(:get)
        .with('/services/data/outputs/tcp/server')
        .and_return(mock_response)

      result = test_obj.list_tcp_servers
      expect(result[:result]).to eq([{ 'name' => 'fwd1:9997' }])
    end
  end

  describe '#create_tcp_server' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'name' => 'fwd2:9997' }) }

    it 'creates a new forwarded server' do
      allow(mock_conn).to receive(:post)
        .with('/services/data/outputs/tcp/server', { name: 'fwd2:9997' })
        .and_return(mock_response)

      result = test_obj.create_tcp_server(name: 'fwd2:9997')
      expect(result[:result]).to eq({ 'name' => 'fwd2:9997' })
    end
  end

  describe '#list_tcp_server_connections' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'entry' => [], 'paging' => {} }) }

    it 'lists active connections' do
      allow(mock_conn).to receive(:get)
        .with('/services/data/outputs/tcp/server/fwd1:9997/allconnections')
        .and_return(mock_response)

      result = test_obj.list_tcp_server_connections(name: 'fwd1:9997')
      expect(result[:result]).to eq([])
    end
  end
end
