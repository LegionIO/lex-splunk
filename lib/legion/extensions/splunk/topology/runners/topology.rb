# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Topology
        module Runners
          module Topology
            include Legion::Extensions::Splunk::Helpers::Client

            def list_search_peers(**opts)
              response = connection(**opts).get('/services/search/distributed/peers')
              normalize_response(response)
            end

            def get_search_peer(name:, **opts)
              response = connection(**opts).get("/services/search/distributed/peers/#{name}")
              normalize_response(response)
            end

            def add_search_peer(name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/search/distributed/peers', params)
              normalize_response(response)
            end

            def remove_search_peer(name:, **opts)
              response = connection(**opts).delete("/services/search/distributed/peers/#{name}")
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
