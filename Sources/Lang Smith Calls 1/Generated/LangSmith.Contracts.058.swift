public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Sandboxes.NetworkLogs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                sandboxId: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Query.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.SandboxapiNetworkHistoryQueryResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Query: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Query.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes"
        \.sandboxId
        "network-logs/query"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Query.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Query {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var authVerdicts: [String]?
        public var cursor: String?
        public var destination: String?
        public var destinationPorts: [Int64]?
        public var directions: [String]?
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var httpStatuses: [Int64]?
        public var methods: [String]?
        public var outcomes: [String]?
        public var pageSize: Int64?
        public var parentActivityId: String?
        public var policyVerdicts: [String]?
        public var protocols: [String]?
        public var search: String?
        public var servicePorts: [Int64]?
        public var since: String?
        public var sources: [String]?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: [String]?

        public init(
            authVerdicts: [String]? = nil,
            cursor: String? = nil,
            destination: String? = nil,
            destinationPorts: [Int64]? = nil,
            directions: [String]? = nil,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            httpStatuses: [Int64]? = nil,
            methods: [String]? = nil,
            outcomes: [String]? = nil,
            pageSize: Int64? = nil,
            parentActivityId: String? = nil,
            policyVerdicts: [String]? = nil,
            protocols: [String]? = nil,
            search: String? = nil,
            servicePorts: [Int64]? = nil,
            since: String? = nil,
            sources: [String]? = nil,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibility: [String]? = nil
        ) {
            self.authVerdicts = authVerdicts
            self.cursor = cursor
            self.destination = destination
            self.destinationPorts = destinationPorts
            self.directions = directions
            self.from = from
            self.httpStatuses = httpStatuses
            self.methods = methods
            self.outcomes = outcomes
            self.pageSize = pageSize
            self.parentActivityId = parentActivityId
            self.policyVerdicts = policyVerdicts
            self.protocols = protocols
            self.search = search
            self.servicePorts = servicePorts
            self.since = since
            self.sources = sources
            self.to = to
            self.visibility = visibility
        }
    }
}
