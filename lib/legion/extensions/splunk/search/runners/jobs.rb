# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Search
        module Runners
          module Jobs
            include Legion::Extensions::Splunk::Helpers::Client

            def create_search_job(search:, earliest_time: nil, latest_time: nil, **opts)
              params = { search: search, earliest_time: earliest_time,
                         latest_time: latest_time }.compact
              response = connection(**opts).post('/services/search/v2/jobs', params)
              normalize_response(response)
            end

            def list_search_jobs(**opts)
              response = connection(**opts).get('/services/search/jobs')
              normalize_response(response)
            end

            def get_search_job(sid:, **opts)
              response = connection(**opts).get("/services/search/jobs/#{sid}")
              normalize_response(response)
            end

            def delete_search_job(sid:, **opts)
              response = connection(**opts).delete("/services/search/jobs/#{sid}")
              normalize_response(response)
            end

            def control_search_job(sid:, action:, **opts)
              response = connection(**opts).post("/services/search/jobs/#{sid}/control", { action: action })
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
