public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Public {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var sessions: LangSmithContracts2.V1.Public.Datasets.Sessions { get }
            var sessionsBulk: LangSmithContracts2.V1.Public.Datasets.SessionsBulk { get }
            var runs: LangSmithContracts2.V1.Public.Datasets.Runs { get }
            var feedback: LangSmithContracts2.V1.Public.Datasets.Feedback { get }
            var comparative: LangSmithContracts2.V1.Public.Datasets.Comparative { get }
            func get(shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Public.Datasets.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.DatasetPublic
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "datasets"
        HTTP.Query.form(LangSmithContracts2.V1.Public.Datasets.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Public.Datasets {
    public enum Request {}
}

extension LangSmithContracts2.V1.Public.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var sortBy: LangSmithContracts2.V1.Public.Datasets.Request.GetQuery.SortBy?
        public var sortByDesc: Bool?

        public init(offset: Int64? = nil, limit: Int64? = nil, sortBy: LangSmithContracts2.V1.Public.Datasets.Request.GetQuery.SortBy? = nil, sortByDesc: Bool? = nil) {
            self.offset = offset
            self.limit = limit
            self.sortBy = sortBy
            self.sortByDesc = sortByDesc
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Request.GetQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Public.Datasets.Request.GetQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case lastSessionStartTime = "last_session_start_time"
        case exampleCount = "example_count"
        case sessionCount = "session_count"
        case modifiedAt = "modified_at"
    }
}
