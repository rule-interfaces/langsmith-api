public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Platform.Sessions {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
    }
}

extension LangSmith.Path.V1.Platform.Sessions {
    public func callAsFunction(_ sessionId: String) -> LangSmith.Path.V1.Platform.Sessions.Item { .init(contract: contract, sessionId: sessionId) }
}
