# frozen_string_literal: true

RSpec.describe Legion::Extensions::Splunk::Search::Runners::Results do
  let(:test_obj) { Object.new.extend(described_class) }
  let(:mock_conn) { instance_double(Faraday::Connection) }
  let(:mock_response) { instance_double(Faraday::Response, body: { 'results' => [{ 'host' => 'srv1' }] }) }

  before do
    allow(test_obj).to receive(:connection).and_return(mock_conn)
  end

  describe '#export_search' do
    it 'gets search/v2/jobs/export with search params' do
      allow(mock_conn).to receive(:get)
        .with('/services/search/v2/jobs/export', { search: 'index=main | head 5' })
        .and_return(mock_response)

      result = test_obj.export_search(search: 'index=main | head 5')
      expect(result[:result]).to eq({ 'results' => [{ 'host' => 'srv1' }] })
    end
  end

  describe '#get_search_results' do
    it 'gets results for a given sid' do
      allow(mock_conn).to receive(:get)
        .with('/services/search/v2/jobs/abc/results', {})
        .and_return(mock_response)

      result = test_obj.get_search_results(sid: 'abc')
      expect(result[:result]).to eq({ 'results' => [{ 'host' => 'srv1' }] })
    end

    it 'passes count and offset params' do
      allow(mock_conn).to receive(:get)
        .with('/services/search/v2/jobs/abc/results', { count: 10, offset: 5 })
        .and_return(mock_response)

      result = test_obj.get_search_results(sid: 'abc', count: 10, offset: 5)
      expect(result[:result]).to eq({ 'results' => [{ 'host' => 'srv1' }] })
    end
  end

  describe '#get_search_events' do
    it 'gets events for a given sid' do
      allow(mock_conn).to receive(:get)
        .with('/services/search/v2/jobs/abc/events', {})
        .and_return(mock_response)

      result = test_obj.get_search_events(sid: 'abc')
      expect(result[:result]).to eq({ 'results' => [{ 'host' => 'srv1' }] })
    end
  end

  describe '#get_search_preview' do
    it 'gets preview results for a given sid' do
      allow(mock_conn).to receive(:get)
        .with('/services/search/v2/jobs/abc/results_preview', {})
        .and_return(mock_response)

      result = test_obj.get_search_preview(sid: 'abc')
      expect(result[:result]).to eq({ 'results' => [{ 'host' => 'srv1' }] })
    end
  end
end
