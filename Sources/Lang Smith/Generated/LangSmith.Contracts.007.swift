public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent {
    public struct Webhook: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
        package let id: String
    }
}

extension LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent {
    public func webhook(_ id: String) -> LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent.Webhook { .init(contract: contract, sessionId: sessionId, id: id) }
}

extension LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent.Webhook {
    public func rollSecret() async throws(LangSmith.Failure) -> LangSmith.TracerSessionIssuesAgentWebhooksIssuesAgentWebhook {
        try await self.contract.v1.platform.sessions.issuesAgent.webhooks.rollSecret(sessionId: self.sessionId, id: self.id)
    }
}
