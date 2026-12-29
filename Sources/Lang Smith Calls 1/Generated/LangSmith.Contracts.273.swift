public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Sso: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var sso: LangSmith.Path.V1.Sso { .init(contract: contract) }
}
