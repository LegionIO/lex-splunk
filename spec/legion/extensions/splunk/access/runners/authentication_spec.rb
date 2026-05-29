# frozen_string_literal: true

RSpec.describe Legion::Extensions::Splunk::Access::Runners::Authentication do
  let(:test_obj) { Object.new.extend(described_class) }
  let(:mock_conn) { instance_double(Faraday::Connection) }

  before do
    allow(test_obj).to receive(:connection).and_return(mock_conn)
  end

  describe '#login' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'sessionKey' => 'abc123' }) }

    it 'posts credentials and returns session key' do
      allow(mock_conn).to receive(:post)
        .with('/services/auth/login', { username: 'admin', password: 'changeme' })
        .and_return(mock_response)

      result = test_obj.login(username: 'admin', password: 'changeme')
      expect(result[:result]).to eq({ 'sessionKey' => 'abc123' })
    end
  end

  describe '#list_tokens' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'entry' => [{ 'name' => 'token1' }], 'paging' => {} }) }

    it 'lists authorization tokens' do
      allow(mock_conn).to receive(:get)
        .with('/services/authorization/tokens')
        .and_return(mock_response)

      result = test_obj.list_tokens
      expect(result[:result]).to eq([{ 'name' => 'token1' }])
    end
  end

  describe '#create_token' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'token' => 'new_token_value' }) }

    it 'creates a new token' do
      allow(mock_conn).to receive(:post)
        .with('/services/authorization/tokens', { name: 'admin', audience: 'legion' })
        .and_return(mock_response)

      result = test_obj.create_token(name: 'admin', audience: 'legion')
      expect(result[:result]).to eq({ 'token' => 'new_token_value' })
    end
  end
end
