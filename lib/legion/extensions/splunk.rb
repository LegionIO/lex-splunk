# frozen_string_literal: true

require 'legion/extensions/splunk/version'
require 'legion/extensions/splunk/helpers/credential'
require 'legion/extensions/splunk/helpers/response'
require 'legion/extensions/splunk/helpers/client'

# Access
require 'legion/extensions/splunk/access/runners/authentication'
require 'legion/extensions/splunk/access/runners/users'
require 'legion/extensions/splunk/access/runners/roles'

# Application
require 'legion/extensions/splunk/application/runners/apps'

# Cluster
require 'legion/extensions/splunk/cluster/runners/config'
require 'legion/extensions/splunk/cluster/runners/peers'
require 'legion/extensions/splunk/cluster/runners/searchhead'

# Configuration
require 'legion/extensions/splunk/configuration/runners/conf'

# Deployment
require 'legion/extensions/splunk/deployment/runners/server'
require 'legion/extensions/splunk/deployment/runners/client'
require 'legion/extensions/splunk/deployment/runners/serverclass'

# Federated Search
require 'legion/extensions/splunk/federated_search/runners/providers'

# Input
require 'legion/extensions/splunk/input/runners/monitor'
require 'legion/extensions/splunk/input/runners/tcp'
require 'legion/extensions/splunk/input/runners/udp'
require 'legion/extensions/splunk/input/runners/scripted'
require 'legion/extensions/splunk/input/runners/http_event_collector'
require 'legion/extensions/splunk/input/runners/ingest'

# Introspection
require 'legion/extensions/splunk/introspection/runners/server'

# Key Value Store
require 'legion/extensions/splunk/key_value/runners/collections'
require 'legion/extensions/splunk/key_value/runners/data'
require 'legion/extensions/splunk/key_value/runners/admin'

# Knowledge
require 'legion/extensions/splunk/knowledge/runners/saved_searches'
require 'legion/extensions/splunk/knowledge/runners/event_types'
require 'legion/extensions/splunk/knowledge/runners/field_extractions'
require 'legion/extensions/splunk/knowledge/runners/tags'
require 'legion/extensions/splunk/knowledge/runners/lookups'

# License
require 'legion/extensions/splunk/license/runners/license'

# Metrics
require 'legion/extensions/splunk/metrics/runners/catalog'
require 'legion/extensions/splunk/metrics/runners/rollup'

# Output
require 'legion/extensions/splunk/output/runners/tcp_default'
require 'legion/extensions/splunk/output/runners/tcp_group'
require 'legion/extensions/splunk/output/runners/tcp_server'

# Search
require 'legion/extensions/splunk/search/runners/jobs'
require 'legion/extensions/splunk/search/runners/results'
require 'legion/extensions/splunk/search/runners/parser'
require 'legion/extensions/splunk/search/runners/alerts'

# SPL2
require 'legion/extensions/splunk/spl2/runners/modules'
require 'legion/extensions/splunk/spl2/runners/datasets'
require 'legion/extensions/splunk/spl2/runners/dispatch'
require 'legion/extensions/splunk/spl2/runners/convert'

# System
require 'legion/extensions/splunk/system/runners/messages'
require 'legion/extensions/splunk/system/runners/server_control'
require 'legion/extensions/splunk/system/runners/logger'
require 'legion/extensions/splunk/system/runners/settings'

# Topology
require 'legion/extensions/splunk/topology/runners/topology'

# Workload Management
require 'legion/extensions/splunk/workload_management/runners/pools'
require 'legion/extensions/splunk/workload_management/runners/rules'
require 'legion/extensions/splunk/workload_management/runners/categories'

# Client (must be last — includes all runners)
require 'legion/extensions/splunk/client'

module Legion
  module Extensions
    module Splunk
      extend Legion::Extensions::Core if Legion::Extensions.const_defined? :Core, false

      def self.default_settings
        {
          host:       'localhost',
          port:       8089,
          scheme:     'https',
          verify_ssl: true,
          token:      nil,
          username:   nil,
          password:   nil
        }
      end
    end
  end
end
