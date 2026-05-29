# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Knowledge
        module Runners
          module SavedSearches
            include Legion::Extensions::Splunk::Helpers::Client

            def list_saved_searches(**opts)
              response = connection(**opts).get('/services/saved/searches')
              normalize_response(response)
            end

            def get_saved_search(name:, **opts)
              response = connection(**opts).get("/services/saved/searches/#{name}")
              normalize_response(response)
            end

            def create_saved_search(name:, search:, **opts)
              params = { name: name, search: search }.merge(
                opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              )
              response = connection(**opts).post('/services/saved/searches', params)
              normalize_response(response)
            end

            def update_saved_search(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/saved/searches/#{name}", params)
              normalize_response(response)
            end

            def delete_saved_search(name:, **opts)
              response = connection(**opts).delete("/services/saved/searches/#{name}")
              normalize_response(response)
            end

            def dispatch_saved_search(name:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/saved/searches/#{name}/dispatch", params)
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
