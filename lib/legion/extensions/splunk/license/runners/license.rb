# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module License
        module Runners
          module License
            include Legion::Extensions::Splunk::Helpers::Client

            def list_license_pools(**opts)
              response = connection(**opts).get('/services/licenser/pools')
              normalize_response(response)
            end

            def list_license_stacks(**opts)
              response = connection(**opts).get('/services/licenser/stacks')
              normalize_response(response)
            end

            def list_license_messages(**opts)
              response = connection(**opts).get('/services/licenser/messages')
              normalize_response(response)
            end

            def get_license_usage(**opts)
              response = connection(**opts).get('/services/licenser/usage')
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
