# frozen_string_literal: true

RSpec.describe Legion::Extensions::Splunk::System::Runners::ServerControl do
  let(:test_obj) { Object.new.extend(described_class) }
  let(:mock_conn) { instance_double(Faraday::Connection) }
  let(:mock_response) { instance_double(Faraday::Response, body: { 'entry' => [{ 'name' => 'restart' }], 'paging' => {} }) }

  before do
    allow(test_obj).to receive(:connection).and_return(mock_conn)
  end

  describe '#list_server_controls' do
    it 'gets available control actions' do
      allow(mock_conn).to receive(:get)
        .with('/services/server/control')
        .and_return(mock_response)

      result = test_obj.list_server_controls
      expect(result[:result]).to eq([{ 'name' => 'restart' }])
    end
  end

  describe '#restart_server' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'messages' => [{ 'text' => 'restarting' }] }) }

    it 'posts restart command' do
      allow(mock_conn).to receive(:post)
        .with('/services/server/control/restart')
        .and_return(mock_response)

      result = test_obj.restart_server
      expect(result[:result]).to eq({ 'messages' => [{ 'text' => 'restarting' }] })
    end
  end

  describe '#restart_webui' do
    let(:mock_response) { instance_double(Faraday::Response, body: {}) }

    it 'posts webui restart command' do
      allow(mock_conn).to receive(:post)
        .with('/services/server/control/restart_webui')
        .and_return(mock_response)

      result = test_obj.restart_webui
      expect(result[:result]).to eq({})
    end
  end
end
