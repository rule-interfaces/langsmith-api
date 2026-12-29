public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExamplesBulkUpdateMetadataResponse: Hashable, Sendable, JSON.Coded {
        public var statuses: [LangSmith.ExamplesBulkUpdateMetadataStatus]

        public init(statuses: [LangSmith.ExamplesBulkUpdateMetadataStatus]) {
            self.statuses = statuses
        }
    }
}
