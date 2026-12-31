public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiNetworkCoverage: Hashable, Sendable, JSON.Coded {
        public var acknowledgedDropped: String?
        public var reason: String?
        public var registeredSources: [String]?
        public var retentionTruncated: Bool?
        public var state: String?

        public init(acknowledgedDropped: String? = nil, reason: String? = nil, registeredSources: [String]? = nil, retentionTruncated: Bool? = nil, state: String? = nil) {
            self.acknowledgedDropped = acknowledgedDropped
            self.reason = reason
            self.registeredSources = registeredSources
            self.retentionTruncated = retentionTruncated
            self.state = state
        }
    }
}
