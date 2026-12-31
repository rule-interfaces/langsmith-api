public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Platform {
    public struct Feature: Sendable {
        package let contract: LangSmithContracts.API
        package let feature: String
    }
}

extension LangSmith.Path.V1.Platform {
    public func feature(_ feature: String) -> LangSmith.Path.V1.Platform.Feature { .init(contract: contract, feature: feature) }
}
