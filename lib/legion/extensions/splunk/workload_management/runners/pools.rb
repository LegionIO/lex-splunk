# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module WorkloadManagement
        module Runners
          module Pools
            include Legion::Extensions::Splunk::Helpers::Client

            def list_workload_pools(**opts)
              response = connection(**opts).get('/services/workloads/pools')
              normalize_response(response)
            end

            def get_workload_pool(name:, **opts)
              response = connection(**opts).get("/services/workloads/pools/#{name}")
              normalize_response(response)
            end

            def create_workload_pool(name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/workloads/pools', params)
              normalize_response(response)
            end

            def update_workload_pool(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/workloads/pools/#{name}", params)
              normalize_response(response)
            end

            def delete_workload_pool(name:, **opts)
              response = connection(**opts).delete("/services/workloads/pools/#{name}")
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
