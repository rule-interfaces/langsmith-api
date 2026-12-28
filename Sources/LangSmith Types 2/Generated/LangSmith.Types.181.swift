public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetsExampleOutputCondition: Hashable, Sendable, JSON.Coded {
        public var key: LangSmith.DatasetsExampleFilterKeyCondition?
        public var value: LangSmith.DatasetsExampleFilterValueCondition?

        public init(key: LangSmith.DatasetsExampleFilterKeyCondition? = nil, value: LangSmith.DatasetsExampleFilterValueCondition? = nil) {
            self.key = key
            self.value = value
        }
    }
}
