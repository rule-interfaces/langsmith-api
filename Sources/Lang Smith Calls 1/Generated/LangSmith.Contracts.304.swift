public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Likes: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var likes: LangSmith.Path.V1.Likes { .init(contract: contract) }
}
