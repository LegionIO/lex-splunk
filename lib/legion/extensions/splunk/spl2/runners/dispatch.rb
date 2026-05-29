# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Spl2
        module Runners
          module Dispatch
            include Legion::Extensions::Splunk::Helpers::Client

            def dispatch_spl2(module_name:, statement:, **opts)
              params = { module: module_name, statement: statement }.merge(
                opts.except(:host, :port, :scheme, :token, :username, :password, :verify_ssl)
              )
              response = connection(**opts).post('/services/search/v2/dispatch', params)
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
