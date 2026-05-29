# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Deployment
        module Runners
          module Client
            include Legion::Extensions::Splunk::Helpers::Client

            def list_deployment_clients(**opts)
              response = connection(**opts).get('/services/deployment/server/clients')
              normalize_response(response)
            end

            def get_deployment_client(name:, **opts)
              response = connection(**opts).get("/services/deployment/server/clients/#{name}")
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
