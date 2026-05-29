# frozen_string_literal: true

RSpec.describe Legion::Extensions::Splunk::Search::Runners::Jobs do
  let(:test_obj) { Object.new.extend(described_class) }
  let(:mock_conn) { instance_double(Faraday::Connection) }
  let(:mock_response) { instance_double(Faraday::Response, body: { 'sid' => 'test_123' }) }

  before do
    allow(test_obj).to receive(:connection).and_return(mock_conn)
  end

  describe '#create_search_job' do
    it 'posts to search/v2/jobs' do
      allow(mock_conn).to receive(:post)
        .with('/services/search/v2/jobs', { search: 'index=main | head 10' })
        .and_return(mock_response)

      result = test_obj.create_search_job(search: 'index=main | head 10')
      expect(result[:result]).to eq({ 'sid' => 'test_123' })
    end
  end

  describe '#list_search_jobs' do
    let(:mock_response) { instance_double(Faraday::Response, body: { 'entry' => [], 'paging' => {} }) }

    it 'gets search/jobs' do
      allow(mock_conn).to receive(:get)
        .with('/services/search/jobs')
        .and_return(mock_response)

      result = test_obj.list_search_jobs
      expect(result[:result]).to eq([])
    end
  end

  describe '#get_search_job' do
    it 'gets search/jobs/{sid}' do
      allow(mock_conn).to receive(:get)
        .with('/services/search/jobs/test_123')
        .and_return(mock_response)

      result = test_obj.get_search_job(sid: 'test_123')
      expect(result[:result]).to eq({ 'sid' => 'test_123' })
    end
  end

  describe '#delete_search_job' do
    it 'deletes search/jobs/{sid}' do
      allow(mock_conn).to receive(:delete)
        .with('/services/search/jobs/test_123')
        .and_return(mock_response)

      result = test_obj.delete_search_job(sid: 'test_123')
      expect(result[:result]).to eq({ 'sid' => 'test_123' })
    end
  end

  describe '#control_search_job' do
    it 'posts control action to search/jobs/{sid}/control' do
      allow(mock_conn).to receive(:post)
        .with('/services/search/jobs/test_123/control', { action: 'pause' })
        .and_return(mock_response)

      result = test_obj.control_search_job(sid: 'test_123', action: 'pause')
      expect(result[:result]).to eq({ 'sid' => 'test_123' })
    end
  end
end
