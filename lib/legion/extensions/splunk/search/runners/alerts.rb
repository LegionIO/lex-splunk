# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Search
        module Runners
          module Alerts
            include Legion::Extensions::Splunk::Helpers::Client

            def list_alert_actions(**opts)
              response = connection(**opts).get('/services/alerts/alert_actions')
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
