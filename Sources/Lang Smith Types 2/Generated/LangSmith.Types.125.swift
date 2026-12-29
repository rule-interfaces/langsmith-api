public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesUsageResponse: Hashable, Sendable, JSON.Coded {
        public var cpuLimitMillicores: Int64?
        public var cpuUsedMillicores: Int64?
        public var memoryLimitBytes: Int64?
        public var memoryUsedBytes: Int64?
        public var poolsCount: Int64?
        public var registriesCount: Int64?
        public var sandboxDirectCount: Int64?
        public var sandboxPoolReplicasCount: Int64?
        public var sandboxRunningCount: Int64?
        public var sandboxStoppedCount: Int64?
        public var sandboxesLimit: Int64?
        public var sandboxesUsed: Int64?
        public var snapshotsCount: Int64?
        public var templatesCount: Int64?

        public init(
            cpuLimitMillicores: Int64? = nil,
            cpuUsedMillicores: Int64? = nil,
            memoryLimitBytes: Int64? = nil,
            memoryUsedBytes: Int64? = nil,
            poolsCount: Int64? = nil,
            registriesCount: Int64? = nil,
            sandboxDirectCount: Int64? = nil,
            sandboxPoolReplicasCount: Int64? = nil,
            sandboxRunningCount: Int64? = nil,
            sandboxStoppedCount: Int64? = nil,
            sandboxesLimit: Int64? = nil,
            sandboxesUsed: Int64? = nil,
            snapshotsCount: Int64? = nil,
            templatesCount: Int64? = nil
        ) {
            self.cpuLimitMillicores = cpuLimitMillicores
            self.cpuUsedMillicores = cpuUsedMillicores
            self.memoryLimitBytes = memoryLimitBytes
            self.memoryUsedBytes = memoryUsedBytes
            self.poolsCount = poolsCount
            self.registriesCount = registriesCount
            self.sandboxDirectCount = sandboxDirectCount
            self.sandboxPoolReplicasCount = sandboxPoolReplicasCount
            self.sandboxRunningCount = sandboxRunningCount
            self.sandboxStoppedCount = sandboxStoppedCount
            self.sandboxesLimit = sandboxesLimit
            self.sandboxesUsed = sandboxesUsed
            self.snapshotsCount = snapshotsCount
            self.templatesCount = templatesCount
        }
    }
}
