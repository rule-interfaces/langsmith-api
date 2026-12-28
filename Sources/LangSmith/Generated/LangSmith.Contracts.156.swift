public import LangSmith_Calls_1

extension LangSmith.Path.V2 {
    public struct Platform: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var platform: LangSmith.Path.V2.Platform { .init(contract: contract) }
}
