# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module System
        module Runners
          module Settings
            include Legion::Extensions::Splunk::Helpers::Client

            def get_server_settings(**opts)
              response = connection(**opts).get('/services/server/settings')
              normalize_response(response)
            end

            def get_server_roles(**opts)
              response = connection(**opts).get('/services/server/roles')
              normalize_response(response)
            end

            def rotate_secret(**opts)
              response = connection(**opts).post('/services/server/security/rotate-splunk-secret')
              normalize_response(response)
            end

            def get_proxy_settings(**opts)
              response = connection(**opts).get('/services/server/httpsettings/proxysettings/proxyConfig')
              normalize_response(response)
            end

            def update_proxy_settings(**opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post('/services/server/httpsettings/proxysettings/proxyConfig', params)
              normalize_response(response)
            end

            def delete_proxy_settings(**opts)
              response = connection(**opts).delete('/services/server/httpsettings/proxysettings/proxyConfig')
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
