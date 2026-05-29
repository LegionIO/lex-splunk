# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Knowledge
        module Runners
          module Lookups
            include Legion::Extensions::Splunk::Helpers::Client

            def list_lookups(**opts)
              response = connection(**opts).get('/services/data/lookup-table-files')
              normalize_response(response)
            end

            def upload_lookup(name:, file_contents:, **opts)
              response = connection(**opts).post('/services/data/lookup-table-files', {
                                                  name: name, 'eai:data' => file_contents
                                                })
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
