public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake)
    public struct DatasetsListDatasetVersionsV2Response: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.DatasetVersion]
        public var nextCursor: String?

        public init(items: [LangSmith.DatasetVersion], nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
