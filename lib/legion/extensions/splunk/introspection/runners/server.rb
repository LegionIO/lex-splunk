# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Introspection
        module Runners
          module Server
            include Legion::Extensions::Splunk::Helpers::Client

            def get_server_info(**opts)
              response = connection(**opts).get('/services/server/info')
              normalize_response(response)
            end

            def get_server_status(**opts)
              response = connection(**opts).get('/services/server/status')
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
