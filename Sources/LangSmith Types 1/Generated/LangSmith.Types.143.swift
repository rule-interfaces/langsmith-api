public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsManagedCodeEvaluatorMetricSetting: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool?
        public var keyName: String?

        public init(isEnabled: Bool? = nil, keyName: String? = nil) {
            self.isEnabled = isEnabled
            self.keyName = keyName
        }
    }
}
