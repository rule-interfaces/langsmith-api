public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentTargetAuthStatus: Hashable, Sendable, JSON.Coded {
        public var hasUnreadableCredentials: Bool?
        public var headerNames: [String]?

        public init(hasUnreadableCredentials: Bool? = nil, headerNames: [String]? = nil) {
            self.hasUnreadableCredentials = hasUnreadableCredentials
            self.headerNames = headerNames
        }
    }
}
