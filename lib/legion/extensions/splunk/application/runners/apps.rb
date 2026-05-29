# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Application
        module Runners
          module Apps
            include Legion::Extensions::Splunk::Helpers::Client

            def list_apps(**opts)
              response = connection(**opts).get('/services/apps/local')
              normalize_response(response)
            end

            def get_app(name:, **opts)
              response = connection(**opts).get("/services/apps/local/#{name}")
              normalize_response(response)
            end

            def install_app(name:, filename: nil, update: nil, **opts)
              params = { name: name, filename: filename, update: update }.compact
              response = connection(**opts).post('/services/apps/local', params)
              normalize_response(response)
            end

            def update_app(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/apps/local/#{name}", params)
              normalize_response(response)
            end

            def delete_app(name:, **opts)
              response = connection(**opts).delete("/services/apps/local/#{name}")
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
