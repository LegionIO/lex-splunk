# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Knowledge
        module Runners
          module FieldExtractions
            include Legion::Extensions::Splunk::Helpers::Client

            def list_field_extractions(**opts)
              response = connection(**opts).get('/services/data/props/extractions')
              normalize_response(response)
            end

            def create_field_extraction(name:, type:, value:, **opts)
              params = { name: name, type: type, value: value }.merge(
                opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              )
              response = connection(**opts).post('/services/data/props/extractions', params)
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
