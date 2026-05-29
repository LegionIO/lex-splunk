# frozen_string_literal: true

RSpec.describe Legion::Extensions::Splunk::Helpers::Credential do
  let(:test_obj) do
    obj = Object.new
    obj.extend(Legion::Extensions::Splunk::Helpers::Client)
    obj
  end

  describe '#resolve_credentials' do
    it 'returns explicit token when provided' do
      result = test_obj.resolve_credentials(token: 'explicit')
      expect(result).to eq({ token: 'explicit' })
    end

    it 'returns explicit username/password when provided' do
      result = test_obj.resolve_credentials(username: 'admin', password: 'secret')
      expect(result).to eq({ username: 'admin', password: 'secret' })
    end

    it 'falls back to environment token' do
      allow(ENV).to receive(:[]).with('SPLUNK_TOKEN').and_return('env_token')
      allow(ENV).to receive(:[]).with('SPLUNK_USERNAME').and_return(nil)
      allow(ENV).to receive(:[]).with('SPLUNK_PASSWORD').and_return(nil)
      result = test_obj.resolve_credentials
      expect(result).to eq({ token: 'env_token' })
    end

    it 'falls back to environment basic auth' do
      allow(ENV).to receive(:[]).with('SPLUNK_TOKEN').and_return(nil)
      allow(ENV).to receive(:[]).with('SPLUNK_USERNAME').and_return('env_user')
      allow(ENV).to receive(:[]).with('SPLUNK_PASSWORD').and_return('env_pass')
      result = test_obj.resolve_credentials
      expect(result).to eq({ username: 'env_user', password: 'env_pass' })
    end

    it 'returns empty hash when no credentials available' do
      allow(ENV).to receive(:[]).and_return(nil)
      result = test_obj.resolve_credentials
      expect(result).to eq({})
    end
  end
end
