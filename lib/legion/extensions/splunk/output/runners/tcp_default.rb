# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Output
        module Runners
          module TcpDefault
            include Legion::Extensions::Splunk::Helpers::Client

            def get_tcp_default(**opts)
              response = connection(**opts).get('/services/data/outputs/tcp/default')
              normalize_response(response)
            end

            def update_tcp_default(**opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post('/services/data/outputs/tcp/default', params)
              normalize_response(response)
            end

            def get_tcp_default_named(name:, **opts)
              response = connection(**opts).get("/services/data/outputs/tcp/default/#{name}")
              normalize_response(response)
            end

            def update_tcp_default_named(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/data/outputs/tcp/default/#{name}", params)
              normalize_response(response)
            end

            def delete_tcp_default_named(name:, **opts)
              response = connection(**opts).delete("/services/data/outputs/tcp/default/#{name}")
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
