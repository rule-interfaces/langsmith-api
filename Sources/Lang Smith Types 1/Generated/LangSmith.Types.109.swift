public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesUpdateDataPlaneFirewallSettings: Hashable, Sendable, JSON.Coded {
        public var allowHttp: Bool?
        public var allowedCidrs: [String: [Int64]]?
        public var allowedDomains: [String]?

        public init(allowHttp: Bool? = nil, allowedCidrs: [String: [Int64]]? = nil, allowedDomains: [String]? = nil) {
            self.allowHttp = allowHttp
            self.allowedCidrs = allowedCidrs
            self.allowedDomains = allowedDomains
        }
    }
}
