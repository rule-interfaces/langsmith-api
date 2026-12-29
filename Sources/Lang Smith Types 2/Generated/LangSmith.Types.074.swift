public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentViewOverridesExperimentViewOverride: Hashable, Sendable, JSON.Coded {
        public var columnOverrides: [LangSmith.ExperimentViewOverridesColumnOverride]?
        public var createdAt: String?
        public var datasetId: String?
        public var id: String?
        public var modifiedAt: String?

        public init(columnOverrides: [LangSmith.ExperimentViewOverridesColumnOverride]? = nil, createdAt: String? = nil, datasetId: String? = nil, id: String? = nil, modifiedAt: String? = nil) {
            self.columnOverrides = columnOverrides
            self.createdAt = createdAt
            self.datasetId = datasetId
            self.id = id
            self.modifiedAt = modifiedAt
        }
    }
}
