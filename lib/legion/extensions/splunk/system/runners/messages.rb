# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module System
        module Runners
          module Messages
            include Legion::Extensions::Splunk::Helpers::Client

            def list_messages(**opts)
              response = connection(**opts).get('/services/messages')
              normalize_response(response)
            end

            def create_message(name:, value:, severity: 'info', **opts)
              params = { name: name, value: value, severity: severity }
              response = connection(**opts).post('/services/messages', params)
              normalize_response(response)
            end

            def get_message(name:, **opts)
              response = connection(**opts).get("/services/messages/#{name}")
              normalize_response(response)
            end

            def delete_message(name:, **opts)
              response = connection(**opts).delete("/services/messages/#{name}")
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
