public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesAnnotationQueueItemReviewAnswer: Hashable, Sendable, JSON.Coded {
        public var answer: LangSmith.AgreementAnswer?
        public var lsUserId: String?

        public init(answer: LangSmith.AgreementAnswer? = nil, lsUserId: String? = nil) {
            self.answer = answer
            self.lsUserId = lsUserId
        }
    }
}
