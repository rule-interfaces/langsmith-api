public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesListAnnotationQueueItemsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.AnnotationqueuesAnnotationQueueListItem]?
        public var nextCursor: String?
        public var previousCursor: String?

        public init(items: [LangSmith.AnnotationqueuesAnnotationQueueListItem]? = nil, nextCursor: String? = nil, previousCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
            self.previousCursor = previousCursor
        }
    }
}
