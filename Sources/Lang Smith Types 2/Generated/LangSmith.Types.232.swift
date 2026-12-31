public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesCreateDataPlaneBYOIAMSettings: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool?
        public var resourceNames: LangSmith.DataPlanesDataPlaneBYOIAMResourceNames?

        public init(isEnabled: Bool? = nil, resourceNames: LangSmith.DataPlanesDataPlaneBYOIAMResourceNames? = nil) {
            self.isEnabled = isEnabled
            self.resourceNames = resourceNames
        }
    }
}
