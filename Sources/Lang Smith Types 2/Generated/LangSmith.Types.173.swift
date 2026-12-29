public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsAgentPermissions: Hashable, Sendable, JSON.Coded {
        public var identity: LangSmith.AgentsAgentPermissions.Identity?
        public var sharedUsers: LangSmith.AgentsSharedUsers?
        public var tenantAccessLevel: LangSmith.AgentsAgentPermissions.TenantAccessLevel?
        public var visibility: LangSmith.AgentsAgentPermissions.Visibility?

        public init(
            identity: LangSmith.AgentsAgentPermissions.Identity? = nil,
            sharedUsers: LangSmith.AgentsSharedUsers? = nil,
            tenantAccessLevel: LangSmith.AgentsAgentPermissions.TenantAccessLevel? = nil,
            visibility: LangSmith.AgentsAgentPermissions.Visibility? = nil
        ) {
            self.identity = identity
            self.sharedUsers = sharedUsers
            self.tenantAccessLevel = tenantAccessLevel
            self.visibility = visibility
        }
    }
}

extension LangSmith.AgentsAgentPermissions.Identity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "personal": .personal
            case "shared": .shared
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .personal: "personal"
        case .shared: "shared"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentsAgentPermissions.TenantAccessLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read": .read
            case "run": .run
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .read: "read"
        case .run: "run"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentsAgentPermissions.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tenant": .tenant
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tenant: "tenant"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentsAgentPermissions {
    public enum Identity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personal
        case shared
        case other(String)
    }
}

extension LangSmith.AgentsAgentPermissions {
    public enum TenantAccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case run
        case write
        case other(String)
    }
}

extension LangSmith.AgentsAgentPermissions {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tenant
        case user
        case other(String)
    }
}
