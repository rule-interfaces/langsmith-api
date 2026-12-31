public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentLinearSyncHealth: Hashable, Sendable, JSON.Coded {
        public var authRequired: Int64?
        public var failed: Int64?
        public var paused: Int64?
        public var pending: Int64?
        public var synced: Int64?

        public init(authRequired: Int64? = nil, failed: Int64? = nil, paused: Int64? = nil, pending: Int64? = nil, synced: Int64? = nil) {
            self.authRequired = authRequired
            self.failed = failed
            self.paused = paused
            self.pending = pending
            self.synced = synced
        }
    }
}
