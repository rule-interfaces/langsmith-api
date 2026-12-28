public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct OrgUsage: Hashable, Sendable, JSON.Coded {
        public var customerId: String
        public var billableMetricId: String
        public var billableMetricName: String
        public var startTimestamp: String
        public var endTimestamp: String
        public var value: Double?
        public var groups: [String: Double]?

        public init(customerId: String, billableMetricId: String, billableMetricName: String, startTimestamp: String, endTimestamp: String, value: Double? = nil, groups: [String: Double]? = nil) {
            self.customerId = customerId
            self.billableMetricId = billableMetricId
            self.billableMetricName = billableMetricName
            self.startTimestamp = startTimestamp
            self.endTimestamp = endTimestamp
            self.value = value
            self.groups = groups
        }
    }
}
