public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogUpstream: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public var serverId: String?
        public var builtinServerKey: String?

        public init(toolName: String, serverId: String? = nil, builtinServerKey: String? = nil) {
            self.toolName = toolName
            self.serverId = serverId
            self.builtinServerKey = builtinServerKey
        }
    }
}
