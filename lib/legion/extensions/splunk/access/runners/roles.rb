# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Access
        module Runners
          module Roles
            include Legion::Extensions::Splunk::Helpers::Client

            def list_roles(**opts)
              response = connection(**opts).get('/services/authorization/roles')
              normalize_response(response)
            end

            def get_role(name:, **opts)
              response = connection(**opts).get("/services/authorization/roles/#{name}")
              normalize_response(response)
            end

            def create_role(name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/authorization/roles', params)
              normalize_response(response)
            end

            def update_role(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/authorization/roles/#{name}", params)
              normalize_response(response)
            end

            def delete_role(name:, **opts)
              response = connection(**opts).delete("/services/authorization/roles/#{name}")
              normalize_response(response)
            end

            def list_capabilities(**opts)
              response = connection(**opts).get('/services/authorization/capabilities')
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
