public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Me: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var me: LangSmith.Path.V1.Me { .init(contract: contract) }
}
