public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesAnnotationQueueItemKeyReviews: Hashable, Sendable, JSON.Coded {
        public var answer: LangSmith.AgreementAnswer?
        public var final: LangSmith.AgreementAnswer?
        public var finalSetAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var finalSetBy: String?
        public var hasFinal: Bool?
        public var key: String?
        public var reviews: [LangSmith.AnnotationqueuesAnnotationQueueItemReviewAnswer]?
        public var state: LangSmith.AnnotationqueuesAnnotationQueueItemKeyReviews.State?

        public init(
            answer: LangSmith.AgreementAnswer? = nil,
            final: LangSmith.AgreementAnswer? = nil,
            finalSetAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finalSetBy: String? = nil,
            hasFinal: Bool? = nil,
            key: String? = nil,
            reviews: [LangSmith.AnnotationqueuesAnnotationQueueItemReviewAnswer]? = nil,
            state: LangSmith.AnnotationqueuesAnnotationQueueItemKeyReviews.State? = nil
        ) {
            self.answer = answer
            self.final = final
            self.finalSetAt = finalSetAt
            self.finalSetBy = finalSetBy
            self.hasFinal = hasFinal
            self.key = key
            self.reviews = reviews
            self.state = state
        }
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueItemKeyReviews.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agreed": .agreed
            case "disagreed": .disagreed
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agreed: "agreed"
        case .disagreed: "disagreed"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueItemKeyReviews {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agreed
        case disagreed
        case none
        case other(String)
    }
}
