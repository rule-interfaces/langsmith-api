public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform {
    public struct Oauth: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var oauth: LangSmith.Path.V1.Platform.Oauth { .init(contract: contract) }
}
