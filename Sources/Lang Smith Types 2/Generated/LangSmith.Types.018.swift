public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StripeTaxId: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var type: String

        public init(value: String, type: String) {
            self.value = value
            self.type = type
        }
    }
}
