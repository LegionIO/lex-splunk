# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module WorkloadManagement
        module Runners
          module Categories
            include Legion::Extensions::Splunk::Helpers::Client

            def list_workload_categories(**opts)
              response = connection(**opts).get('/services/workloads/categories')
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
