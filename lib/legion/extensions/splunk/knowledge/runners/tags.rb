# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Knowledge
        module Runners
          module Tags
            include Legion::Extensions::Splunk::Helpers::Client

            def list_tags(**opts)
              response = connection(**opts).get('/services/search/tags')
              normalize_response(response)
            end

            def get_tag(name:, **opts)
              response = connection(**opts).get("/services/search/tags/#{name}")
              normalize_response(response)
            end

            def update_tag(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/search/tags/#{name}", params)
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
