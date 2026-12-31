public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetsExampleFilter: Hashable, Sendable, JSON.Coded {
        public var outputs: [LangSmith.DatasetsExampleOutputCondition]

        public init(outputs: [LangSmith.DatasetsExampleOutputCondition]) {
            self.outputs = outputs
        }
    }
}
