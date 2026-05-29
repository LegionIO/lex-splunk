# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Output
        module Runners
          module TcpServer
            include Legion::Extensions::Splunk::Helpers::Client

            def list_tcp_servers(**opts)
              response = connection(**opts).get('/services/data/outputs/tcp/server')
              normalize_response(response)
            end

            def create_tcp_server(name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/data/outputs/tcp/server', params)
              normalize_response(response)
            end

            def get_tcp_server(name:, **opts)
              response = connection(**opts).get("/services/data/outputs/tcp/server/#{name}")
              normalize_response(response)
            end

            def update_tcp_server(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/data/outputs/tcp/server/#{name}", params)
              normalize_response(response)
            end

            def delete_tcp_server(name:, **opts)
              response = connection(**opts).delete("/services/data/outputs/tcp/server/#{name}")
              normalize_response(response)
            end

            def list_tcp_server_connections(name:, **opts)
              response = connection(**opts).get("/services/data/outputs/tcp/server/#{name}/allconnections")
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
