public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagCount: Hashable, Sendable, JSON.Coded {
        public var tag: String
        public var count: Int64

        public init(tag: String, count: Int64) {
            self.tag = tag
            self.count = count
        }
    }
}
