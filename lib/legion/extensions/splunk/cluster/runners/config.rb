# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Cluster
        module Runners
          module Config
            include Legion::Extensions::Splunk::Helpers::Client

            def get_cluster_config(**opts)
              response = connection(**opts).get('/services/cluster/config')
              normalize_response(response)
            end

            def update_cluster_config(**opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post('/services/cluster/config', params)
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
