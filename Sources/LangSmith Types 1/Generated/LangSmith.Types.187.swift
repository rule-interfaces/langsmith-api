public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesDataPlaneSandboxHostSettings: Hashable, Sendable, JSON.Coded {
        public var headroomHosts: Int64
        public var maxHosts: Int64
        public var maxHostsLimit: Int64
        public var minHosts: Int64

        public init(headroomHosts: Int64, maxHosts: Int64, maxHostsLimit: Int64, minHosts: Int64) {
            self.headroomHosts = headroomHosts
            self.maxHosts = maxHosts
            self.maxHostsLimit = maxHostsLimit
            self.minHosts = minHosts
        }
    }
}
