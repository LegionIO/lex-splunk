# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Search
        module Runners
          module Parser
            include Legion::Extensions::Splunk::Helpers::Client

            def parse_search(q:, **opts)
              response = connection(**opts).get('/services/search/v2/parser', { q: q })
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
