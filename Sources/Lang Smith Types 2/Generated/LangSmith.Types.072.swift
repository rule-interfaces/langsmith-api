public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesListReviewersResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.AnnotationqueuesReviewerProgress]?
        public var nextCursor: String?

        public init(items: [LangSmith.AnnotationqueuesReviewerProgress]? = nil, nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
