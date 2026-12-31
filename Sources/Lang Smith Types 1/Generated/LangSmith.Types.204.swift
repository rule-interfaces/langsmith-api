public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthnSandboxCreateRateLimit: Hashable, Sendable, JSON.Coded {
        public var burst: Int64?
        public var perSecond: Int64?

        public init(burst: Int64? = nil, perSecond: Int64? = nil) {
            self.burst = burst
            self.perSecond = perSecond
        }
    }
}
