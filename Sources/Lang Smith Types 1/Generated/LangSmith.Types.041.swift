import Coder_Macros
public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelFeedbackSource: Hashable, Sendable, JSON.Coded {
        @Absent(LangSmith.ModelFeedbackSource.TypeValue.model)
        public let type: LangSmith.ModelFeedbackSource.TypeValue
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
            self.type = .model
        }

        private init(type: LangSmith.ModelFeedbackSource.TypeValue, metadata: JSON?) {
            self.type = type
            self.metadata = metadata
        }
    }
}

extension LangSmith.ModelFeedbackSource.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.ModelFeedbackSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case model
    }
}
