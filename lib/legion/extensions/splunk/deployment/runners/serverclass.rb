# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Deployment
        module Runners
          module Serverclass
            include Legion::Extensions::Splunk::Helpers::Client

            def list_serverclass_apps(name:, **opts)
              response = connection(**opts).get("/services/deployment/server/serverclasses/#{name}/apps")
              normalize_response(response)
            end

            def add_serverclass_app(name:, app:, **opts)
              response = connection(**opts).post("/services/deployment/server/serverclasses/#{name}/apps", { name: app })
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
