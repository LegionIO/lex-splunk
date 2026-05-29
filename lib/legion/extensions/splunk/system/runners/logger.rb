# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module System
        module Runners
          module Logger
            include Legion::Extensions::Splunk::Helpers::Client

            def list_loggers(**opts)
              response = connection(**opts).get('/services/server/logger')
              normalize_response(response)
            end

            def get_logger(name:, **opts)
              response = connection(**opts).get("/services/server/logger/#{name}")
              normalize_response(response)
            end

            def set_log_level(name:, level:, **opts)
              response = connection(**opts).post("/services/server/logger/#{name}", { level: level })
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
