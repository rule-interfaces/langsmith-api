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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var restriction: LangSmithContracts1.V1.Orgs.Current.Roles.Restriction { get }
            func list(_ query: LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.Role]
            func create(_ request: LangSmithContracts1.V1.Orgs.Current.Roles.Request.Create) async throws(LangSmith.Failure) -> LangSmith.Role
            func update(roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts1.V1.Orgs.Current.Roles.Request.Update) async throws(LangSmith.Failure) -> LangSmith.Role
            func delete(roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.Role
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/roles"
        HTTP.Query.form(LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/roles"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.Roles.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/orgs/current/roles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.Roles.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/current/roles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sortBy: [LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery.SortBy]?
        public var sortOrder: [LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery.SortOrder]?

        public init(sortBy: [LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery.SortBy]? = nil, sortOrder: [LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery.SortOrder]? = nil) {
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var description: String
        public var permissions: [String]
        public var accessScope: LangSmithContracts1.V1.Orgs.Current.Roles.Request.Create.AccessScope?

        public init(displayName: String, description: String, permissions: [String], accessScope: LangSmithContracts1.V1.Orgs.Current.Roles.Request.Create.AccessScope? = nil) {
            self.displayName = displayName
            self.description = description
            self.permissions = permissions
            self.accessScope = accessScope
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var description: String
        public var permissions: [String]

        public init(displayName: String, description: String, permissions: [String]) {
            self.displayName = displayName
            self.description = description
            self.permissions = permissions
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case displayName = "display_name"
        case createdAt = "created_at"
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Request.Create.AccessScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "workspace": .workspace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .workspace: "workspace"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Request.Create {
    public enum AccessScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case workspace
        case other(String)
    }
}
