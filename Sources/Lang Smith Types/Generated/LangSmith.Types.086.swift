public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetsV2DatasetsExperimentRunsResponseBody: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.DatasetsV2ExampleWithRuns]?
        public var nextCursor: String?

        public init(items: [LangSmith.DatasetsV2ExampleWithRuns]? = nil, nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
