# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Cluster
        module Runners
          module Peers
            include Legion::Extensions::Splunk::Helpers::Client

            def list_cluster_peers(**opts)
              response = connection(**opts).get('/services/cluster/master/peers')
              normalize_response(response)
            end

            def get_cluster_peer(name:, **opts)
              response = connection(**opts).get("/services/cluster/master/peers/#{name}")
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
