public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiNetworkDecision: Hashable, Sendable, JSON.Coded {
        public var layer: String?
        public var reason: String?
        public var revision: String?
        public var verdict: String?

        public init(layer: String? = nil, reason: String? = nil, revision: String? = nil, verdict: String? = nil) {
            self.layer = layer
            self.reason = reason
            self.revision = revision
            self.verdict = verdict
        }
    }
}
