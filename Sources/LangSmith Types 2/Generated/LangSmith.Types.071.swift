public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesAddAnnotationQueueItemsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.AnnotationqueuesAnnotationQueueItem]?

        public init(items: [LangSmith.AnnotationqueuesAnnotationQueueItem]? = nil) {
            self.items = items
        }
    }
}
