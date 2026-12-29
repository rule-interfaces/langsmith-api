public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesListPublicDataPlanesResponse: Hashable, Sendable, JSON.Coded {
        public var dataPlanes: [LangSmith.DataPlanesPublicDataPlane]?

        public init(dataPlanes: [LangSmith.DataPlanesPublicDataPlane]? = nil) {
            self.dataPlanes = dataPlanes
        }
    }
}
