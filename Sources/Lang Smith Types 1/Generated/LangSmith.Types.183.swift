public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesDataPlaneFirewallSettings: Hashable, Sendable, JSON.Coded {
        public var allowHttp: Bool
        public var allowedCidrs: [String: [Int64]]
        public var allowedDomains: [String]

        public init(allowHttp: Bool, allowedCidrs: [String: [Int64]], allowedDomains: [String]) {
            self.allowHttp = allowHttp
            self.allowedCidrs = allowedCidrs
            self.allowedDomains = allowedDomains
        }
    }
}
