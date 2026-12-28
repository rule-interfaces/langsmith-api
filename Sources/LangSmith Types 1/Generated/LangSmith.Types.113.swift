public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesUpdateDataPlaneSandboxHostSettings: Hashable, Sendable, JSON.Coded {
        public var headroomHosts: Int64?
        public var maxHosts: Int64?
        public var minHosts: Int64?

        public init(headroomHosts: Int64? = nil, maxHosts: Int64? = nil, minHosts: Int64? = nil) {
            self.headroomHosts = headroomHosts
            self.maxHosts = maxHosts
            self.minHosts = minHosts
        }
    }
}
