public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Comments: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var comments: LangSmith.Path.V1.Comments { .init(contract: contract) }
}
