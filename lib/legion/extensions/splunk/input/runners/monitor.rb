# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Input
        module Runners
          module Monitor
            include Legion::Extensions::Splunk::Helpers::Client

            def list_monitor_inputs(**opts)
              response = connection(**opts).get('/services/data/inputs/monitor')
              normalize_response(response)
            end

            def create_monitor_input(name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/data/inputs/monitor', params)
              normalize_response(response)
            end

            def get_monitor_input(name:, **opts)
              response = connection(**opts).get("/services/data/inputs/monitor/#{name}")
              normalize_response(response)
            end

            def update_monitor_input(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/data/inputs/monitor/#{name}", params)
              normalize_response(response)
            end

            def delete_monitor_input(name:, **opts)
              response = connection(**opts).delete("/services/data/inputs/monitor/#{name}")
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
