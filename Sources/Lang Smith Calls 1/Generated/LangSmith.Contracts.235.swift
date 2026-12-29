public import Lang_Smith_Types

extension LangSmith.Path.V1.Public {
    public struct Version: Sendable {
        package let contract: LangSmithContracts.API
        package let version: String
    }
}

extension LangSmith.Path.V1.Public {
    public func version(_ version: String) -> LangSmith.Path.V1.Public.Version { .init(contract: contract, version: version) }
}
