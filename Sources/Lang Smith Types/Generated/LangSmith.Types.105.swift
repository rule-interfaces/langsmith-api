public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesProxyConfig: Hashable, Sendable, JSON.Coded {
        public var accessControl: LangSmith.SandboxesAccessControl?
        public var callbacks: [LangSmith.SandboxesCallback]?
        public var description: String?
        public var noProxy: [String]?
        public var outbound: LangSmith.SandboxesProxyOutbound?
        public var rules: [LangSmith.SandboxesProxyRule]?

        public init(
            accessControl: LangSmith.SandboxesAccessControl? = nil,
            callbacks: [LangSmith.SandboxesCallback]? = nil,
            description: String? = nil,
            noProxy: [String]? = nil,
            outbound: LangSmith.SandboxesProxyOutbound? = nil,
            rules: [LangSmith.SandboxesProxyRule]? = nil
        ) {
            self.accessControl = accessControl
            self.callbacks = callbacks
            self.description = description
            self.noProxy = noProxy
            self.outbound = outbound
            self.rules = rules
        }
    }
}
