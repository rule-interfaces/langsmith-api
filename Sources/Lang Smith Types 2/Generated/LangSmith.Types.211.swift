public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesItemKeyAgreement: Hashable, Sendable, JSON.Coded {
        public var answer: LangSmith.AgreementAnswer?
        public var hasFinal: Bool?
        public var state: LangSmith.AnnotationqueuesItemKeyAgreement.State?

        public init(answer: LangSmith.AgreementAnswer? = nil, hasFinal: Bool? = nil, state: LangSmith.AnnotationqueuesItemKeyAgreement.State? = nil) {
            self.answer = answer
            self.hasFinal = hasFinal
            self.state = state
        }
    }
}

extension LangSmith.AnnotationqueuesItemKeyAgreement.State {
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

extension LangSmith.AnnotationqueuesItemKeyAgreement {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agreed
        case disagreed
        case none
        case other(String)
    }
}
