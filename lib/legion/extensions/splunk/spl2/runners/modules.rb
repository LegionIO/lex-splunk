# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Spl2
        module Runners
          module Modules
            include Legion::Extensions::Splunk::Helpers::Client

            def list_spl2_modules(**opts)
              response = connection(**opts).get('/services/search/v2/modules')
              normalize_response(response)
            end

            def get_spl2_module(name:, **opts)
              response = connection(**opts).get("/services/search/v2/modules/#{name}")
              normalize_response(response)
            end

            def create_spl2_module(name:, definition:, **opts)
              params = { definition: definition }.merge(
                opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              )
              response = connection(**opts).put("/services/search/v2/modules/#{name}", params)
              normalize_response(response)
            end

            def delete_spl2_module(name:, **opts)
              response = connection(**opts).delete("/services/search/v2/modules/#{name}")
              normalize_response(response)
            end

            def get_spl2_module_permissions(name:, **opts)
              response = connection(**opts).get("/services/search/v2/modules/#{name}/permissions")
              normalize_response(response)
            end

            def update_spl2_module_permissions(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).put("/services/search/v2/modules/#{name}/permissions", params)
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
