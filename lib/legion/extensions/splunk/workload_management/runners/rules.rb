# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module WorkloadManagement
        module Runners
          module Rules
            include Legion::Extensions::Splunk::Helpers::Client

            def list_workload_rules(**opts)
              response = connection(**opts).get('/services/workloads/rules')
              normalize_response(response)
            end

            def create_workload_rule(predicate:, workload_pool:, **opts)
              params = { predicate: predicate, workload_pool: workload_pool }.merge(
                opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              )
              response = connection(**opts).post('/services/workloads/rules', params)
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
