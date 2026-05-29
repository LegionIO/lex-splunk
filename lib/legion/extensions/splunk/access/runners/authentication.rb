# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Access
        module Runners
          module Authentication
            include Legion::Extensions::Splunk::Helpers::Client

            def login(username:, password:, **)
              response = connection(**).post('/services/auth/login', { username: username, password: password })
              normalize_response(response)
            end

            def list_tokens(**opts)
              response = connection(**opts).get('/services/authorization/tokens')
              normalize_response(response)
            end

            def create_token(name:, audience: nil, expires_on: nil, **opts)
              params = { name: name, audience: audience, expires_on: expires_on }.compact
              response = connection(**opts).post('/services/authorization/tokens', params)
              normalize_response(response)
            end

            def delete_token(id:, **opts)
              response = connection(**opts).delete("/services/authorization/tokens/#{id}")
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
