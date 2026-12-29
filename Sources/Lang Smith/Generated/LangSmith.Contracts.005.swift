public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent {
    public struct Overview: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
    }
}

extension LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent {
    public var overview: LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent.Overview { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent.Overview {
    public func update(content: String? = nil, parentCommit: String? = nil) async throws(LangSmith.Failure) -> LangSmith.AgentSaveOverviewResponse {
        try await self.contract.v1.platform.sessions.issuesAgent.overview.update(
            sessionId: self.sessionId,
            LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Overview.Request.Update(content: content, parentCommit: parentCommit)
        )
    }
}
