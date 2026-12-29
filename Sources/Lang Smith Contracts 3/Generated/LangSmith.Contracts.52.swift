public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts3.V1.Agents.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.AgentplatformAgentListResponse
            func create(
                _ request: LangSmithContracts3.V1.Agents.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.Agents.Reply.CreateHeaders, LangSmith.AgentplatformAgent>
            func get(agentId: String, _ query: LangSmithContracts3.V1.Agents.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.AgentplatformAgent
            func update(agentId: String, _ request: LangSmithContracts3.V1.Agents.Request.Update) async throws(LangSmith.Failure) -> LangSmith.AgentplatformAgent
            func delete(agentId: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts3.V1.Agents: HTTP.Interface {}

extension LangSmithContracts3.V1.Agents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/agents"
        HTTP.Query.form(LangSmithContracts3.V1.Agents.Request.ListQuery.self)
    }
}

extension LangSmithContracts3.V1.Agents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agents"
        HTTP.Body.json(LangSmithContracts3.V1.Agents.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts3.V1.Agents.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.AgentplatformAgent.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts3.V1.Agents.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.AgentplatformAgent.coder)), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts3.V1.Agents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/agents"
        \.agentId
        HTTP.Query.form(LangSmithContracts3.V1.Agents.Request.GetQuery.self)
    }
}

extension LangSmithContracts3.V1.Agents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/agents"
        \.agentId
        HTTP.Body.json(LangSmithContracts3.V1.Agents.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.Agents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/agents"
        \.agentId
    }
}

extension LangSmithContracts3.V1.Agents {
    public enum Request {}
}

extension LangSmithContracts3.V1.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var includeCount: Bool?
        public var cursor: String?
        public var sortBy: LangSmithContracts3.V1.Agents.Request.ListQuery.SortBy?
        public var sortOrder: LangSmithContracts3.V1.Agents.Request.ListQuery.SortOrder?
        public var id: [String]?
        public var name: String?
        public var search: String?
        public var sourceType: LangSmithContracts3.V1.Agents.Request.ListQuery.SourceType?

        public init(
            pageSize: Int64? = nil,
            includeCount: Bool? = nil,
            cursor: String? = nil,
            sortBy: LangSmithContracts3.V1.Agents.Request.ListQuery.SortBy? = nil,
            sortOrder: LangSmithContracts3.V1.Agents.Request.ListQuery.SortOrder? = nil,
            id: [String]? = nil,
            name: String? = nil,
            search: String? = nil,
            sourceType: LangSmithContracts3.V1.Agents.Request.ListQuery.SourceType? = nil
        ) {
            self.pageSize = pageSize
            self.includeCount = includeCount
            self.cursor = cursor
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.id = id
            self.name = name
            self.search = search
            self.sourceType = sourceType
        }
    }
}

extension LangSmithContracts3.V1.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var sourceType: LangSmithContracts3.V1.Agents.Request.Create.SourceType
        public var agentType: LangSmithContracts3.V1.Agents.Request.Create.AgentType?
        public var name: String?
        public var productionOnly: Bool?

        public init(
            id: String,
            sourceType: LangSmithContracts3.V1.Agents.Request.Create.SourceType,
            agentType: LangSmithContracts3.V1.Agents.Request.Create.AgentType? = nil,
            name: String? = nil,
            productionOnly: Bool? = nil
        ) {
            self.id = id
            self.sourceType = sourceType
            self.agentType = agentType
            self.name = name
            self.productionOnly = productionOnly
        }
    }
}

extension LangSmithContracts3.V1.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension LangSmithContracts3.V1.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var agentType: LangSmithContracts3.V1.Agents.Request.Update.AgentType?
        public var name: String?
        public var ownerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceType: LangSmithContracts3.V1.Agents.Request.Update.SourceType?

        public init(
            agentType: LangSmithContracts3.V1.Agents.Request.Update.AgentType? = nil,
            name: String? = nil,
            ownerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceType: LangSmithContracts3.V1.Agents.Request.Update.SourceType? = nil
        ) {
            self.agentType = agentType
            self.name = name
            self.ownerId = ownerId
            self.sourceType = sourceType
        }
    }
}

extension LangSmithContracts3.V1.Agents {
    public enum Reply {}
}

extension LangSmithContracts3.V1.Agents.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts3.V1.Agents.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Agents.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Agents.Request.ListQuery.SourceType {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Agents.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lastRunStartTime = "last_run_start_time"
        case name
        case createdAt = "created_at"
    }
}

extension LangSmithContracts3.V1.Agents.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension LangSmithContracts3.V1.Agents.Request.ListQuery {
    public enum SourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lsd = "LSD"
        case mda = "MDA"
        case external = "EXTERNAL"
        case fleet = "FLEET"
    }
}

extension LangSmithContracts3.V1.Agents.Request.Create.AgentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM": .custom
            case "CODING": .coding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "CUSTOM"
        case .coding: "CODING"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.Agents.Request.Create.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LSD": .lsd
            case "MDA": .mda
            case "EXTERNAL": .external
            case "FLEET": .fleet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lsd: "LSD"
        case .mda: "MDA"
        case .external: "EXTERNAL"
        case .fleet: "FLEET"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.Agents.Request.Create {
    public enum AgentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case coding
        case other(String)
    }
}

extension LangSmithContracts3.V1.Agents.Request.Create {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lsd
        case mda
        case external
        case fleet
        case other(String)
    }
}

extension LangSmithContracts3.V1.Agents.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts3.V1.Agents.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts3.V1.Agents.Request.Update.AgentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM": .custom
            case "CODING": .coding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "CUSTOM"
        case .coding: "CODING"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.Agents.Request.Update.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LSD": .lsd
            case "MDA": .mda
            case "EXTERNAL": .external
            case "FLEET": .fleet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lsd: "LSD"
        case .mda: "MDA"
        case .external: "EXTERNAL"
        case .fleet: "FLEET"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.Agents.Request.Update {
    public enum AgentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case coding
        case other(String)
    }
}

extension LangSmithContracts3.V1.Agents.Request.Update {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lsd
        case mda
        case external
        case fleet
        case other(String)
    }
}
