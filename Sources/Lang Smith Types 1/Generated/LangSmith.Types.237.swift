public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogServer: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String?
        public var key: String?
        public var host: String?

        public init(name: String, id: String? = nil, key: String? = nil, host: String? = nil) {
            self.name = name
            self.id = id
            self.key = key
            self.host = host
        }
    }
}
