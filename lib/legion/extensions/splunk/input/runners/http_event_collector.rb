# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Input
        module Runners
          module HttpEventCollector
            include Legion::Extensions::Splunk::Helpers::Client

            def list_hec_tokens(**opts)
              response = connection(**opts).get('/services/data/inputs/http')
              normalize_response(response)
            end

            def create_hec_token(name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/data/inputs/http', params)
              normalize_response(response)
            end

            def get_hec_token(name:, **opts)
              response = connection(**opts).get("/services/data/inputs/http/#{name}")
              normalize_response(response)
            end

            def update_hec_token(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/data/inputs/http/#{name}", params)
              normalize_response(response)
            end

            def delete_hec_token(name:, **opts)
              response = connection(**opts).delete("/services/data/inputs/http/#{name}")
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
