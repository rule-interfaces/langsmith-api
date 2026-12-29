public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Runs.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts.API.V2.Runs.Users.Query.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.RunsanalyticsQueryUsersResponse
        }
    }
}

extension LangSmithContracts.API.V2.Runs.Users.Query: HTTP.Interface {}

extension LangSmithContracts.API.V2.Runs.Users.Query.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/runs/users/query"
        HTTP.Body.json(LangSmithContracts.API.V2.Runs.Users.Query.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Runs.Users.Query {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Runs.Users.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var cursor: String?
        public var filter: String?
        public var maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pageSize: Int64?
        public var statsWaitMs: Int64?
        public var traceFilter: String?

        public init(
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            cursor: String? = nil,
            filter: String? = nil,
            maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            statsWaitMs: Int64? = nil,
            traceFilter: String? = nil
        ) {
            self.projectId = projectId
            self.cursor = cursor
            self.filter = filter
            self.maxStartTime = maxStartTime
            self.minStartTime = minStartTime
            self.pageSize = pageSize
            self.statsWaitMs = statsWaitMs
            self.traceFilter = traceFilter
        }
    }
}
