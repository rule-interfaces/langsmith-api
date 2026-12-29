public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Role: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var displayName: String
        public var description: String
        public var permissions: [String]
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accessScope: LangSmith.Role.AccessScope?
        public var isRestricted: Bool?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            displayName: String,
            description: String,
            permissions: [String],
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accessScope: LangSmith.Role.AccessScope? = nil,
            isRestricted: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.displayName = displayName
            self.description = description
            self.permissions = permissions
            self.organizationId = organizationId
            self.accessScope = accessScope
            self.isRestricted = isRestricted
        }
    }
}

extension LangSmith.Role.AccessScope {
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

extension LangSmith.Role {
    public enum AccessScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case workspace
        case other(String)
    }
}
