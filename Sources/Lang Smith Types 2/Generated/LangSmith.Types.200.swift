public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesDataPlaneCustomDomain: Hashable, Sendable, JSON.Coded {
        public var certificateSecretId: String?
        public var dnsRecords: [LangSmith.DataPlanesDataPlaneDNSRecord]?
        public var hostname: String?

        public init(certificateSecretId: String? = nil, dnsRecords: [LangSmith.DataPlanesDataPlaneDNSRecord]? = nil, hostname: String? = nil) {
            self.certificateSecretId = certificateSecretId
            self.dnsRecords = dnsRecords
            self.hostname = hostname
        }
    }
}
