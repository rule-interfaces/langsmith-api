public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String
        public var accessScope: LangSmith.PermissionResponse.AccessScope

        public init(name: String, description: String, accessScope: LangSmith.PermissionResponse.AccessScope) {
            self.name = name
            self.description = description
            self.accessScope = accessScope
        }
    }
}

extension LangSmith.PermissionResponse.AccessScope {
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

extension LangSmith.PermissionResponse {
    public enum AccessScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case workspace
        case other(String)
    }
}
