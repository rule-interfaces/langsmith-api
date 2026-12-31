public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiGitMountRefSpec: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: LangSmith.SandboxapiGitMountRefSpec.TypeValue

        public init(name: String, type: LangSmith.SandboxapiGitMountRefSpec.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension LangSmith.SandboxapiGitMountRefSpec.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "branch": .branch
            case "tag": .tag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .branch: "branch"
        case .tag: "tag"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxapiGitMountRefSpec {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case branch
        case tag
        case other(String)
    }
}
