import Coder_Macros
public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppFeedbackSource: Hashable, Sendable, JSON.Coded {
        @Absent(LangSmith.AppFeedbackSource.TypeValue.app)
        public let type: LangSmith.AppFeedbackSource.TypeValue
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
            self.type = .app
        }

        private init(type: LangSmith.AppFeedbackSource.TypeValue, metadata: JSON?) {
            self.type = type
            self.metadata = metadata
        }
    }
}

extension LangSmith.AppFeedbackSource.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.AppFeedbackSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}
