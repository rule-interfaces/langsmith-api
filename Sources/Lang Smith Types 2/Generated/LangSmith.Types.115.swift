public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesAccessDelegation: Hashable, Sendable, JSON.Coded {
        public let mode: LangSmith.SandboxesAccessDelegation.Mode
        public var permissions: [String]

        public init(permissions: [String]) {
            self.permissions = permissions
            self.mode = .explicit
        }

        private init(mode: LangSmith.SandboxesAccessDelegation.Mode, permissions: [String]) {
            self.mode = mode
            self.permissions = permissions
        }
    }
}

extension LangSmith.SandboxesAccessDelegation.Mode {
    public var description: String { rawValue }
}

extension LangSmith.SandboxesAccessDelegation {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case explicit = "EXPLICIT"
    }
}
