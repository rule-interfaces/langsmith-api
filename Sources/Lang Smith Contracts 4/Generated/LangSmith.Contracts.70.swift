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

extension LangSmithContracts4.V1.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.AgentsListAgentsResponse
            func get(
                agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts4.V1.Fleet.Agents.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.LangchainComSmithFleetAgentsAgent
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Agents: HTTP.Interface {}

extension LangSmithContracts4.V1.Fleet.Agents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fleet/agents"
        HTTP.Query.form(LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Fleet.Agents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fleet/agents"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts4.V1.Fleet.Agents.Request.GetQuery.self)
    }
}

extension LangSmithContracts4.V1.Fleet.Agents {
    public enum Request {}
}

extension LangSmithContracts4.V1.Fleet.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var name: String?
        public var audience: LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.Audience?
        public var sortBy: LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.SortBy?
        public var sortOrder: LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.SortOrder?
        public var isArchived: Bool?
        public var include: String?
        public var id: [String]?

        public init(
            pageSize: Int64? = nil,
            cursor: String? = nil,
            name: String? = nil,
            audience: LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.Audience? = nil,
            sortBy: LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.SortBy? = nil,
            sortOrder: LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.SortOrder? = nil,
            isArchived: Bool? = nil,
            include: String? = nil,
            id: [String]? = nil
        ) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.name = name
            self.audience = audience
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.isArchived = isArchived
            self.include = include
            self.id = id
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: LangSmithContracts4.V1.Fleet.Agents.Request.GetQuery.Include?

        public init(include: LangSmithContracts4.V1.Fleet.Agents.Request.GetQuery.Include? = nil) {
            self.include = include
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.Audience {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery {
    public enum Audience: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case tenant
        case workspaceAdmin = "workspace_admin"
    }
}

extension LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case name
    }
}

extension LangSmithContracts4.V1.Fleet.Agents.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension LangSmithContracts4.V1.Fleet.Agents.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Fleet.Agents.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case owner
        case files
    }
}
