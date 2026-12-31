public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartsResponse: Hashable, Sendable, JSON.Coded {
        public var sections: [LangSmith.CustomChartsSection]

        public init(sections: [LangSmith.CustomChartsSection]) {
            self.sections = sections
        }
    }
}
