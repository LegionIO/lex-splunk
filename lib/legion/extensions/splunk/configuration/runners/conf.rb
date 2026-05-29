# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Configuration
        module Runners
          module Conf
            include Legion::Extensions::Splunk::Helpers::Client

            def list_conf_files(**opts)
              response = connection(**opts).get('/services/properties')
              normalize_response(response)
            end

            def list_stanzas(file:, **opts)
              response = connection(**opts).get("/services/configs/conf-#{file}")
              normalize_response(response)
            end

            def get_stanza(file:, stanza:, **opts)
              response = connection(**opts).get("/services/configs/conf-#{file}/#{stanza}")
              normalize_response(response)
            end

            def create_stanza(file:, name:, **opts)
              params = { name: name }.merge(opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl))
              response = connection(**opts).post("/services/configs/conf-#{file}", params)
              normalize_response(response)
            end

            def update_stanza(file:, stanza:, **opts)
              params = opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              response = connection(**opts).post("/services/configs/conf-#{file}/#{stanza}", params)
              normalize_response(response)
            end

            def delete_stanza(file:, stanza:, **opts)
              response = connection(**opts).delete("/services/configs/conf-#{file}/#{stanza}")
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
