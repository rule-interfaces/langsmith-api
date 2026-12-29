public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamEvent: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var data: String

        public init(event: String, data: String) {
            self.event = event
            self.data = data
        }
    }
}
