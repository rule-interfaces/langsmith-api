public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupabaseAttributeMappingKey: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var array: Bool?

        public init(name: String, array: Bool? = nil) {
            self.name = name
            self.array = array
        }
    }
}
