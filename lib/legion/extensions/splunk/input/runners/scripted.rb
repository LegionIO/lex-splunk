# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Input
        module Runners
          module Scripted
            include Legion::Extensions::Splunk::Helpers::Client

            def list_scripted_inputs(**opts)
              response = connection(**opts).get('/services/data/inputs/script')
              normalize_response(response)
            end

            def create_scripted_input(name:, interval:, **opts)
              params = { name: name, interval: interval }.merge(
                opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              )
              response = connection(**opts).post('/services/data/inputs/script', params)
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
