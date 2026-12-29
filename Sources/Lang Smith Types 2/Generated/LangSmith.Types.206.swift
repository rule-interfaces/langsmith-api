public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxCreateRateLimit: Hashable, Sendable, JSON.Coded {
        public var perSecond: Int64?
        public var burst: Int64?

        public init(perSecond: Int64? = nil, burst: Int64? = nil) {
            self.perSecond = perSecond
            self.burst = burst
        }
    }
}
