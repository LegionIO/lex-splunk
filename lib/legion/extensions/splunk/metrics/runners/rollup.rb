# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Metrics
        module Runners
          module Rollup
            include Legion::Extensions::Splunk::Helpers::Client

            def list_rollup_policies(**opts)
              response = connection(**opts).get('/services/catalog/metricstore/rollup')
              normalize_response(response)
            end

            def create_rollup_policy(index:, **opts)
              params = { index: index }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/catalog/metricstore/rollup', params)
              normalize_response(response)
            end

            def get_rollup_policy(index:, **opts)
              response = connection(**opts).get("/services/catalog/metricstore/rollup/#{index}")
              normalize_response(response)
            end

            def update_rollup_policy(index:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/catalog/metricstore/rollup/#{index}", params)
              normalize_response(response)
            end

            def delete_rollup_policy(index:, **opts)
              response = connection(**opts).delete("/services/catalog/metricstore/rollup/#{index}")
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
