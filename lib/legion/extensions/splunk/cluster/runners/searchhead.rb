# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Cluster
        module Runners
          module Searchhead
            include Legion::Extensions::Splunk::Helpers::Client

            def list_searchhead_members(**opts)
              response = connection(**opts).get('/services/shcluster/member/members')
              normalize_response(response)
            end

            def get_shcluster_config(**opts)
              response = connection(**opts).get('/services/shcluster/config')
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
