# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Spl2
        module Runners
          module Datasets
            include Legion::Extensions::Splunk::Helpers::Client

            def list_spl2_datasets(**opts)
              response = connection(**opts).get('/services/search/v2/datasets')
              normalize_response(response)
            end

            def get_spl2_dataset(id:, **opts)
              response = connection(**opts).get("/services/search/v2/datasets/#{id}")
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
