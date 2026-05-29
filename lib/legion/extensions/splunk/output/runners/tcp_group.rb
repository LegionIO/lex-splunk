# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Output
        module Runners
          module TcpGroup
            include Legion::Extensions::Splunk::Helpers::Client

            def list_tcp_groups(**opts)
              response = connection(**opts).get('/services/data/outputs/tcp/group')
              normalize_response(response)
            end

            def create_tcp_group(name:, servers:, **opts)
              params = { name: name, servers: servers }.merge(
                opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              )
              response = connection(**opts).post('/services/data/outputs/tcp/group', params)
              normalize_response(response)
            end

            def get_tcp_group(name:, **opts)
              response = connection(**opts).get("/services/data/outputs/tcp/group/#{name}")
              normalize_response(response)
            end

            def update_tcp_group(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/data/outputs/tcp/group/#{name}", params)
              normalize_response(response)
            end

            def delete_tcp_group(name:, **opts)
              response = connection(**opts).delete("/services/data/outputs/tcp/group/#{name}")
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
