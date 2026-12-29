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

extension LangSmithContracts4.V1.Fleet.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.UsageUserUsagePage
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Usage.Users: HTTP.Interface {}

extension LangSmithContracts4.V1.Fleet.Usage.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fleet/usage/users"
        HTTP.Query.form(LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Fleet.Usage.Users {
    public enum Request {}
}

extension LangSmithContracts4.V1.Fleet.Usage.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pageSize: Int64?
        public var cursor: String?
        public var sortBy: LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery.SortBy?
        public var sortOrder: LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery.SortOrder?
        public var email: String?

        public init(
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pageSize: Int64? = nil,
            cursor: String? = nil,
            sortBy: LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery.SortBy? = nil,
            sortOrder: LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery.SortOrder? = nil,
            email: String? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.pageSize = pageSize
            self.cursor = cursor
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.email = email
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cost
        case runs
        case agentCount = "agent_count"
        case lastUsed = "last_used"
        case firstUsed = "first_used"
    }
}

extension LangSmithContracts4.V1.Fleet.Usage.Users.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
