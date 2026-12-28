public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackCategory: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var label: String?

        public init(value: Double, label: String? = nil) {
            self.value = value
            self.label = label
        }
    }
}
