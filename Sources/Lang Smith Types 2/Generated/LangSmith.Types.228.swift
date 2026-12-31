public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesProxyHeader: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: LangSmith.SandboxesProxyHeader.TypeValue
        public var isSet: Bool?
        public var value: String?

        public init(name: String, type: LangSmith.SandboxesProxyHeader.TypeValue, isSet: Bool? = nil, value: String? = nil) {
            self.name = name
            self.type = type
            self.isSet = isSet
            self.value = value
        }
    }
}

extension LangSmith.SandboxesProxyHeader.TypeValue {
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

extension LangSmith.SandboxesProxyHeader {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plaintext
        case opaque
        case workspaceSecret
        case other(String)
    }
}
