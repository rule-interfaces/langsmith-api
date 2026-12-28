public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogSandboxCluster: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var ingressUrl: String
        public var volumeUuid: String?
        public var isQuietWindowSkipRequested: Bool?

        public init(name: String, ingressUrl: String, volumeUuid: String? = nil, isQuietWindowSkipRequested: Bool? = nil) {
            self.name = name
            self.ingressUrl = ingressUrl
            self.volumeUuid = volumeUuid
            self.isQuietWindowSkipRequested = isQuietWindowSkipRequested
        }
    }
}
