public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var threadId: String
        public var previews: [String: String]

        public init(threadId: String, previews: [String: String]) {
            self.threadId = threadId
            self.previews = previews
        }
    }
}
