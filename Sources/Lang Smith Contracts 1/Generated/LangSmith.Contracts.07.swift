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
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Sessions.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func get(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts1.V1.Sessions.Insights.Runs.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.FetchClusteringJobRunsResult
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Runs: HTTP.Interface {}

extension LangSmithContracts1.V1.Sessions.Insights.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "insights"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Query.form(LangSmithContracts1.V1.Sessions.Insights.Runs.Request.GetQuery.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Runs {
    public enum Request {}
}

extension LangSmithContracts1.V1.Sessions.Insights.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var limit: Int64?
        public var offset: Int64?
        public var attributeSortKey: String?
        public var attributeSortOrder: LangSmithContracts1.V1.Sessions.Insights.Runs.Request.GetQuery.AttributeSortOrder?

        public init(
            clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            attributeSortKey: String? = nil,
            attributeSortOrder: LangSmithContracts1.V1.Sessions.Insights.Runs.Request.GetQuery.AttributeSortOrder? = nil
        ) {
            self.clusterId = clusterId
            self.limit = limit
            self.offset = offset
            self.attributeSortKey = attributeSortKey
            self.attributeSortOrder = attributeSortOrder
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Insights.Runs.Request.GetQuery.AttributeSortOrder {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Sessions.Insights.Runs.Request.GetQuery {
    public enum AttributeSortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
