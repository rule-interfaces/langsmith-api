public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesAnnotationQueueItemReviews: Hashable, Sendable, JSON.Coded {
        public var keys: [LangSmith.AnnotationqueuesAnnotationQueueItemKeyReviews]?
        public var reviewers: [LangSmith.AnnotationqueuesAnnotationQueueItemReviewer]?

        public init(keys: [LangSmith.AnnotationqueuesAnnotationQueueItemKeyReviews]? = nil, reviewers: [LangSmith.AnnotationqueuesAnnotationQueueItemReviewer]? = nil) {
            self.keys = keys
            self.reviewers = reviewers
        }
    }
}
