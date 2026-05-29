# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Access
        module Runners
          module Users
            include Legion::Extensions::Splunk::Helpers::Client

            def list_users(**opts)
              response = connection(**opts).get('/services/authentication/users')
              normalize_response(response)
            end

            def get_user(name:, **opts)
              response = connection(**opts).get("/services/authentication/users/#{name}")
              normalize_response(response)
            end

            def create_user(name:, password:, roles:, **opts)
              params = { name: name, password: password, roles: roles }
              response = connection(**opts).post('/services/authentication/users', params)
              normalize_response(response)
            end

            def update_user(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/authentication/users/#{name}", params)
              normalize_response(response)
            end

            def delete_user(name:, **opts)
              response = connection(**opts).delete("/services/authentication/users/#{name}")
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
