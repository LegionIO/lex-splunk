# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module FederatedSearch
        module Runners
          module Providers
            include Legion::Extensions::Splunk::Helpers::Client

            def list_providers(**opts)
              response = connection(**opts).get('/services/federated/providers')
              normalize_response(response)
            end

            def get_provider(name:, **opts)
              response = connection(**opts).get("/services/federated/providers/#{name}")
              normalize_response(response)
            end

            def create_provider(name:, type:, **opts)
              params = { name: name, type: type }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/federated/providers', params)
              normalize_response(response)
            end

            def update_provider(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/federated/providers/#{name}", params)
              normalize_response(response)
            end

            def delete_provider(name:, **opts)
              response = connection(**opts).delete("/services/federated/providers/#{name}")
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
