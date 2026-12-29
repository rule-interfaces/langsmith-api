public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform {
    public struct Orgs: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var orgs: LangSmith.Path.V1.Platform.Orgs { .init(contract: contract) }
}
