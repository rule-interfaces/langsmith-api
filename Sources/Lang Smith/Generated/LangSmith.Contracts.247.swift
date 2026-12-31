public import Lang_Smith_Calls_1

extension LangSmith.Path {
    public struct Auth: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path {
    public var auth: LangSmith.Path.Auth { .init(contract: contract) }
}
