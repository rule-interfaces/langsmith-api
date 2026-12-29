public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Platform.Sessions.Item {
    public struct Issues: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
    }
}

extension LangSmith.Path.V1.Platform.Sessions.Item {
    public var issues: LangSmith.Path.V1.Platform.Sessions.Item.Issues { .init(contract: contract, sessionId: sessionId) }
}
