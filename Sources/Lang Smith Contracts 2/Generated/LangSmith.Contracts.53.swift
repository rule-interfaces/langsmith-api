public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Lang_Smith_Types

extension LangSmithContracts2.V1.Public.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.Public.Datasets.Sessions.Request.ListQuery
            ) async throws(LangSmith.Failure) -> [LangSmith.TracerSession]
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Sessions: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Datasets.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "datasets/sessions"
        HTTP.Query.form(LangSmithContracts2.V1.Public.Datasets.Sessions.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Sessions {
    public enum Request {}
}

extension LangSmithContracts2.V1.Public.Datasets.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var name: String?
        public var nameContains: String?
        public var datasetVersion: String?
        public var sortBy: LangSmithContracts2.V1.Public.Datasets.Sessions.Request.ListQuery.SortBy?
        public var sortByDesc: Bool?
        public var sortByFeedbackKey: String?
        public var sortByFeedbackSource: String?
        public var offset: Int64?
        public var limit: Int64?
        public var facets: Bool?
        public var useApproxStats: Bool?
        public var statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var statsSelect: [String]?
        public var statsFilter: String?

        public init(
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            name: String? = nil,
            nameContains: String? = nil,
            datasetVersion: String? = nil,
            sortBy: LangSmithContracts2.V1.Public.Datasets.Sessions.Request.ListQuery.SortBy? = nil,
            sortByDesc: Bool? = nil,
            sortByFeedbackKey: String? = nil,
            sortByFeedbackSource: String? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            facets: Bool? = nil,
            useApproxStats: Bool? = nil,
            statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statsSelect: [String]? = nil,
            statsFilter: String? = nil
        ) {
            self.id = id
            self.name = name
            self.nameContains = nameContains
            self.datasetVersion = datasetVersion
            self.sortBy = sortBy
            self.sortByDesc = sortByDesc
            self.sortByFeedbackKey = sortByFeedbackKey
            self.sortByFeedbackSource = sortByFeedbackSource
            self.offset = offset
            self.limit = limit
            self.facets = facets
            self.useApproxStats = useApproxStats
            self.statsStartTime = statsStartTime
            self.statsSelect = statsSelect
            self.statsFilter = statsFilter
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Sessions.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Public.Datasets.Sessions.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case startTime = "start_time"
        case lastRunStartTime = "last_run_start_time"
        case latencyP50 = "latency_p50"
        case latencyP99 = "latency_p99"
        case errorRate = "error_rate"
        case feedback
    }
}
