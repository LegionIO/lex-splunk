# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Metrics
        module Runners
          module Catalog
            include Legion::Extensions::Splunk::Helpers::Client

            def list_metrics(**opts)
              response = connection(**opts).get('/services/catalog/metricstore/metrics')
              normalize_response(response)
            end

            def list_dimensions(**opts)
              response = connection(**opts).get('/services/catalog/metricstore/dimensions')
              normalize_response(response)
            end

            def get_dimension_values(name:, **opts)
              response = connection(**opts).get("/services/catalog/metricstore/dimensions/#{name}/values")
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
