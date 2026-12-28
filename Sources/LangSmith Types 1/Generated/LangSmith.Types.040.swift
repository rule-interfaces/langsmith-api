import Coder_Macros
public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIFeedbackSource: Hashable, Sendable, JSON.Coded {
        @Absent(LangSmith.APIFeedbackSource.TypeValue.api)
        public let type: LangSmith.APIFeedbackSource.TypeValue
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
            self.type = .api
        }

        private init(type: LangSmith.APIFeedbackSource.TypeValue, metadata: JSON?) {
            self.type = type
            self.metadata = metadata
        }
    }
}

extension LangSmith.APIFeedbackSource.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.APIFeedbackSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}
