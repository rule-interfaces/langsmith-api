public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent {
    public struct Webhooks: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
    }
}

extension LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent {
    public var webhooks: LangSmith.Path.V1.Platform.Sessions.Item.IssuesAgent.Webhooks { .init(contract: contract, sessionId: sessionId) }
}
