public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesDataPlaneBYOIAMResourceNames: Hashable, Sendable, JSON.Coded {
        public var karpenterInstanceProfileName: String?
        public var roleNames: [String: String]?

        public init(karpenterInstanceProfileName: String? = nil, roleNames: [String: String]? = nil) {
            self.karpenterInstanceProfileName = karpenterInstanceProfileName
            self.roleNames = roleNames
        }
    }
}
