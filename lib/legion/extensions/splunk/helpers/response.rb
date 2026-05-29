# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      module Helpers
        module Response
          def normalize_response(response)
            body = response.body
            return { result: body } unless body.is_a?(Hash)

            if body.key?('entry')
              { result: body['entry'], paging: extract_paging(body) }
            else
              { result: body }
            end
          end

          private

          def extract_paging(body)
            paging = body['paging'] || {}
            { total: paging['total'], per_page: paging['perPage'], offset: paging['offset'] }
          end
        end
      end
    end
  end
end
