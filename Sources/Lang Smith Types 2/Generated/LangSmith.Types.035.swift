public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseBodyForRunsGenerateQuery: Hashable, Sendable, JSON.Coded {
        public var filter: String
        public var feedbackUrls: [String: String]

        public init(filter: String, feedbackUrls: [String: String]) {
            self.filter = filter
            self.feedbackUrls = feedbackUrls
        }
    }
}
