public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesCreateDataPlaneCMKSettings: Hashable, Sendable, JSON.Coded {
        public var keyArn: String?
        public var serviceKeyArns: [String: String]?

        public init(keyArn: String? = nil, serviceKeyArns: [String: String]? = nil) {
            self.keyArn = keyArn
            self.serviceKeyArns = serviceKeyArns
        }
    }
}
