import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform {
    public struct Features: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var features: LangSmith.Path.V1.Platform.Features { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Features {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.FeaturesFeatureConfig] { try await self.contract.v1.platform.features.list() }
}
