public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesDataPlaneImageRegistry: Hashable, Sendable, JSON.Coded {
        public var location: String
        public var repositoryId: String

        public init(location: String, repositoryId: String) {
            self.location = location
            self.repositoryId = repositoryId
        }
    }
}
