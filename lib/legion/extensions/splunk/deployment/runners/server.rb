# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Deployment
        module Runners
          module Server
            include Legion::Extensions::Splunk::Helpers::Client

            def list_serverclasses(**opts)
              response = connection(**opts).get('/services/deployment/server/serverclasses')
              normalize_response(response)
            end

            def get_serverclass(name:, **opts)
              response = connection(**opts).get("/services/deployment/server/serverclasses/#{name}")
              normalize_response(response)
            end

            def create_serverclass(name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post('/services/deployment/server/serverclasses', params)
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
