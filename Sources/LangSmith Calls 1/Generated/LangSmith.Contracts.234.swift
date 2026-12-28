public import LangSmith_Types

extension LangSmith.Path.V1.Public {
    public struct Schemas: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Public {
    public var schemas: LangSmith.Path.V1.Public.Schemas { .init(contract: contract) }
}
