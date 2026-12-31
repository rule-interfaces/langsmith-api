public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentLinearIntegrationPatch: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var projectId: String?
        public var projectName: String?
        public var teamId: String?
        public var teamKey: String?
        public var teamName: String?
        public var workspaceId: String?
        public var workspaceName: String?

        public init(
            enabled: Bool? = nil,
            projectId: String? = nil,
            projectName: String? = nil,
            teamId: String? = nil,
            teamKey: String? = nil,
            teamName: String? = nil,
            workspaceId: String? = nil,
            workspaceName: String? = nil
        ) {
            self.enabled = enabled
            self.projectId = projectId
            self.projectName = projectName
            self.teamId = teamId
            self.teamKey = teamKey
            self.teamName = teamName
            self.workspaceId = workspaceId
            self.workspaceName = workspaceName
        }
    }
}
