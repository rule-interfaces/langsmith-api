public import Lang_Smith_Calls_1

extension LangSmith.Path.V2 {
    public struct AiSearch: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var aiSearch: LangSmith.Path.V2.AiSearch { .init(contract: contract) }
}
