# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Spl2
        module Runners
          module Convert
            include Legion::Extensions::Splunk::Helpers::Client

            def convert_spl_to_spl2(spl:, **opts)
              response = connection(**opts).post('/services/search/v2/convert', { spl: spl })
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
