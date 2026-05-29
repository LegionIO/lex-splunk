# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module System
        module Runners
          module ServerControl
            include Legion::Extensions::Splunk::Helpers::Client

            def list_server_controls(**opts)
              response = connection(**opts).get('/services/server/control')
              normalize_response(response)
            end

            def restart_server(**opts)
              response = connection(**opts).post('/services/server/control/restart')
              normalize_response(response)
            end

            def restart_webui(**opts)
              response = connection(**opts).post('/services/server/control/restart_webui')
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
