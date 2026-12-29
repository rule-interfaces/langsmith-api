public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Platform {
    public struct Sessions: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var sessions: LangSmith.Path.V1.Platform.Sessions { .init(contract: contract) }
}
