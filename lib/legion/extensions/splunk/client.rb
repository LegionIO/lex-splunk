# frozen_string_literal: true

module Legion
  module Extensions
    module Splunk
      class Client
        include Helpers::Client

        # Access
        include Access::Runners::Authentication
        include Access::Runners::Users
        include Access::Runners::Roles

        # Application
        include Application::Runners::Apps

        # Cluster
        include Cluster::Runners::Config
        include Cluster::Runners::Peers
        include Cluster::Runners::Searchhead

        # Configuration
        include Configuration::Runners::Conf

        # Deployment
        include Deployment::Runners::Server
        include Deployment::Runners::Client
        include Deployment::Runners::Serverclass

        # Federated Search
        include FederatedSearch::Runners::Providers

        # Input
        include Input::Runners::Monitor
        include Input::Runners::Tcp
        include Input::Runners::Udp
        include Input::Runners::Scripted
        include Input::Runners::HttpEventCollector
        include Input::Runners::Ingest

        # Introspection
        include Introspection::Runners::Server

        # Key Value Store
        include KeyValue::Runners::Collections
        include KeyValue::Runners::Data
        include KeyValue::Runners::Admin

        # Knowledge
        include Knowledge::Runners::SavedSearches
        include Knowledge::Runners::EventTypes
        include Knowledge::Runners::FieldExtractions
        include Knowledge::Runners::Tags
        include Knowledge::Runners::Lookups

        # License
        include License::Runners::License

        # Metrics
        include Metrics::Runners::Catalog
        include Metrics::Runners::Rollup

        # Output
        include Output::Runners::TcpDefault
        include Output::Runners::TcpGroup
        include Output::Runners::TcpServer

        # Search
        include Search::Runners::Jobs
        include Search::Runners::Results
        include Search::Runners::Parser
        include Search::Runners::Alerts

        # SPL2
        include Spl2::Runners::Modules
        include Spl2::Runners::Datasets
        include Spl2::Runners::Dispatch
        include Spl2::Runners::Convert

        # System
        include System::Runners::Messages
        include System::Runners::ServerControl
        include System::Runners::Logger
        include System::Runners::Settings

        # Topology
        include Topology::Runners::Topology

        # Workload Management
        include WorkloadManagement::Runners::Pools
        include WorkloadManagement::Runners::Rules
        include WorkloadManagement::Runners::Categories

        def initialize(host: nil, port: nil, scheme: nil, token: nil,
                       username: nil, password: nil, verify_ssl: nil, **extra)
          @opts = { host: host, port: port, scheme: scheme, token: token,
                    username: username, password: password,
                    verify_ssl: verify_ssl, **extra }.compact
        end

        private

        def connection(**overrides)
          super(**@opts, **overrides)
        end
      end
    end
  end
end
