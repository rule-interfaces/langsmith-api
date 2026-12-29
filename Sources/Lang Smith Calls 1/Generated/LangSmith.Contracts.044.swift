public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Sandboxes.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Costs: Costs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.SandboxesSandboxUsageCostsResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Usage.Costs: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Usage.Costs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/usage/costs"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Usage.Costs {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var resourceType: LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery.ResourceType?
        public var resourceIds: [String]?
        public var pageSize: Int64?
        public var granularity: LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery.Granularity?
        public var cursor: String?
        public var includeTotals: Bool?
        public var includeDaily: Bool?

        public init(
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            resourceType: LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery.ResourceType? = nil,
            resourceIds: [String]? = nil,
            pageSize: Int64? = nil,
            granularity: LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery.Granularity? = nil,
            cursor: String? = nil,
            includeTotals: Bool? = nil,
            includeDaily: Bool? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.resourceType = resourceType
            self.resourceIds = resourceIds
            self.pageSize = pageSize
            self.granularity = granularity
            self.cursor = cursor
            self.includeTotals = includeTotals
            self.includeDaily = includeDaily
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery.ResourceType {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery.Granularity {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery {
    public enum ResourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sandbox = "SANDBOX"
        case snapshot = "SNAPSHOT"
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Usage.Costs.Request.ListQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour = "HOUR"
        case resource = "RESOURCE"
    }
}
