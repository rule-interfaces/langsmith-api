public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesProxySecretValue: Hashable, Sendable, JSON.Coded {
        public var type: LangSmith.SandboxesProxySecretValue.TypeValue
        public var isSet: Bool?
        public var value: String?

        public init(type: LangSmith.SandboxesProxySecretValue.TypeValue, isSet: Bool? = nil, value: String? = nil) {
            self.type = type
            self.isSet = isSet
            self.value = value
        }
    }
}

extension LangSmith.SandboxesProxySecretValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plaintext": .plaintext
            case "opaque": .opaque
            case "workspace_secret": .workspaceSecret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plaintext: "plaintext"
        case .opaque: "opaque"
        case .workspaceSecret: "workspace_secret"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxesProxySecretValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plaintext
        case opaque
        case workspaceSecret
        case other(String)
    }
}
