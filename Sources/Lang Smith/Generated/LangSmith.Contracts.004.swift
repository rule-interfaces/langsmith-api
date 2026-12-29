public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Sessions.Item {
    public struct IssuesAgent: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
    }
}

extension LangSmith.Path.V1.Platform.Sessions.Item {
    public var issuesAgent: LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent {
    public func get() async throws(LangSmith.Failure) -> LangSmith.AgentIssuesAgent { try await self.contract.v1.platform.sessions.issuesAgent.get(sessionId: self.sessionId) }

    public func create(
        analysisLevel: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Create.AnalysisLevel? = nil,
        autoOpenFixPr: Bool? = nil,
        contextHubRepoHandle: String? = nil,
        githubBaseBranch: String? = nil,
        githubRepoSubdir: String? = nil,
        githubRepoUrl: String? = nil,
        githubRepos: [LangSmith.AgentGithubRepoInput]? = nil,
        priorities: [String]? = nil,
        runFilter: String? = nil,
        userInstructions: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AgentIssuesAgent {
        try await self.contract.v1.platform.sessions.issuesAgent.create(
            sessionId: self.sessionId,
            LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Create(
                analysisLevel: analysisLevel,
                autoOpenFixPr: autoOpenFixPr,
                contextHubRepoHandle: contextHubRepoHandle,
                githubBaseBranch: githubBaseBranch,
                githubRepoSubdir: githubRepoSubdir,
                githubRepoUrl: githubRepoUrl,
                githubRepos: githubRepos,
                priorities: priorities,
                runFilter: runFilter,
                userInstructions: userInstructions
            )
        )
    }

    public func update(
        agentOverviewAccepted: Bool? = nil,
        analysisLevel: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Update.AnalysisLevel? = nil,
        autoOpenFixPr: Bool? = nil,
        contextHubRepoHandle: String? = nil,
        cronEnabled: Bool? = nil,
        githubBaseBranch: String? = nil,
        githubRepoSubdir: String? = nil,
        githubRepoUrl: String? = nil,
        linearIntegration: LangSmith.AgentLinearIntegrationPatch? = nil,
        previewVerifyEnabled: Bool? = nil,
        previewVerifyNoTrigger: Bool? = nil,
        priorities: [String]? = nil,
        runFilter: String? = nil,
        sessionAgentOverviewRepoId: String? = nil,
        sessionLcuSpendLimitMonthly: String? = nil,
        targetAuth: LangSmith.AgentTargetAuthInput? = nil,
        userInstructions: String? = nil,
        validationDeploymentId: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AgentIssuesAgent {
        try await self.contract.v1.platform.sessions.issuesAgent.update(
            sessionId: self.sessionId,
            LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Update(
                agentOverviewAccepted: agentOverviewAccepted,
                analysisLevel: analysisLevel,
                autoOpenFixPr: autoOpenFixPr,
                contextHubRepoHandle: contextHubRepoHandle,
                cronEnabled: cronEnabled,
                githubBaseBranch: githubBaseBranch,
                githubRepoSubdir: githubRepoSubdir,
                githubRepoUrl: githubRepoUrl,
                linearIntegration: linearIntegration,
                previewVerifyEnabled: previewVerifyEnabled,
                previewVerifyNoTrigger: previewVerifyNoTrigger,
                priorities: priorities,
                runFilter: runFilter,
                sessionAgentOverviewRepoId: sessionAgentOverviewRepoId,
                sessionLcuSpendLimitMonthly: sessionLcuSpendLimitMonthly,
                targetAuth: targetAuth,
                userInstructions: userInstructions,
                validationDeploymentId: validationDeploymentId
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.sessions.issuesAgent.delete(sessionId: self.sessionId) }
}
