# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Search
        module Runners
          module Results
            include Legion::Extensions::Splunk::Helpers::Client

            def export_search(search:, earliest_time: nil, latest_time: nil, **opts)
              params = { search: search, earliest_time: earliest_time,
                         latest_time: latest_time }.compact
              response = connection(**opts).get('/services/search/v2/jobs/export', params)
              normalize_response(response)
            end

            def get_search_events(sid:, count: nil, offset: nil, **opts)
              params = { count: count, offset: offset }.compact
              response = connection(**opts).get("/services/search/v2/jobs/#{sid}/events", params)
              normalize_response(response)
            end

            def get_search_results(sid:, count: nil, offset: nil, **opts)
              params = { count: count, offset: offset }.compact
              response = connection(**opts).get("/services/search/v2/jobs/#{sid}/results", params)
              normalize_response(response)
            end

            def get_search_preview(sid:, count: nil, offset: nil, **opts)
              params = { count: count, offset: offset }.compact
              response = connection(**opts).get("/services/search/v2/jobs/#{sid}/results_preview", params)
              normalize_response(response)
            end

            include Legion::Extensions::Helpers::Lex if Legion::Extensions.const_defined?(:Helpers, false) &&
                                                        Legion::Extensions::Helpers.const_defined?(:Lex, false)
          end
        end
      end
    end
  end
end
