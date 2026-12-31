public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesAddReviewerResponse: Hashable, Sendable, JSON.Coded {
        public var identityId: String?

        public init(identityId: String? = nil) {
            self.identityId = identityId
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExamplesExamplesDeletedResponse: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var exampleIds: [String]?

        public init(count: Int64? = nil, exampleIds: [String]? = nil) {
            self.count = count
            self.exampleIds = exampleIds
        }
    }
}
