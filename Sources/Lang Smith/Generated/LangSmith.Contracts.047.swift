public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Platform {
    public struct SessionId: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
    }
}

extension LangSmith.Path.V1.Platform {
    public func sessionId(_ sessionId: String) -> LangSmith.Path.V1.Platform.SessionId { .init(contract: contract, sessionId: sessionId) }
}
