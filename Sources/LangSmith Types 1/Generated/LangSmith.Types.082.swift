public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExamplesExamplesCreatedResponse: Hashable, Sendable, JSON.Coded {
        public var asOf: String?
        public var count: Int64?
        public var exampleIds: [String]?

        public init(asOf: String? = nil, count: Int64? = nil, exampleIds: [String]? = nil) {
            self.asOf = asOf
            self.count = count
            self.exampleIds = exampleIds
        }
    }
}
