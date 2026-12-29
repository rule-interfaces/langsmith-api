public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesCreateDataPlaneCustomDomainAws: Hashable, Sendable, JSON.Coded {
        public var certificateArn: String
        public var hostname: String

        public init(certificateArn: String, hostname: String) {
            self.certificateArn = certificateArn
            self.hostname = hostname
        }
    }
}
