public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Prompts: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var prompts: LangSmith.Path.V1.Prompts { .init(contract: contract) }
}
