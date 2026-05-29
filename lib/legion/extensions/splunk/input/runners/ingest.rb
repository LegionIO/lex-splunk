# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Input
        module Runners
          module Ingest
            include Legion::Extensions::Splunk::Helpers::Client

            def list_ingest_destinations(**opts)
              response = connection(**opts).get('/services/data/ingest/rfsdestinations')
              normalize_response(response)
            end

            def create_ingest_destination(name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/data/ingest/rfsdestinations', params)
              normalize_response(response)
            end

            def delete_ingest_destination(name:, **opts)
              response = connection(**opts).delete("/services/data/ingest/rfsdestinations/#{name}")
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
