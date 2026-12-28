import Coder_Macros
public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoEvalFeedbackSource: Hashable, Sendable, JSON.Coded {
        @Absent(LangSmith.AutoEvalFeedbackSource.TypeValue.autoEval)
        public let type: LangSmith.AutoEvalFeedbackSource.TypeValue
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
            self.type = .autoEval
        }

        private init(type: LangSmith.AutoEvalFeedbackSource.TypeValue, metadata: JSON?) {
            self.type = type
            self.metadata = metadata
        }
    }
}

extension LangSmith.AutoEvalFeedbackSource.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.AutoEvalFeedbackSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case autoEval = "auto_eval"
    }
}
