public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentsOperations: Hashable, Sendable, JSON.Coded {
        public var rename: [String: String]?
        public var retain: [String]?

        public init(rename: [String: String]? = nil, retain: [String]? = nil) {
            self.rename = rename
            self.retain = retain
        }
    }
}
