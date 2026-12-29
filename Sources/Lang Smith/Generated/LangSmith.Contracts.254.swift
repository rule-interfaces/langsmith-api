public import Lang_Smith_Calls_1

extension LangSmith.Path {
    public struct Me: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path {
    public var me: LangSmith.Path.Me { .init(contract: contract) }
}
