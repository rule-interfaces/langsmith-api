public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Feature {
    public struct DisabledModels: Sendable {
        package let contract: LangSmithContracts.API
        package let feature: String
    }
}

extension LangSmith.Path.V1.Platform.Feature {
    public var disabledModels: LangSmith.Path.V1.Platform.Feature.DisabledModels { .init(contract: contract, feature: feature) }
}

extension LangSmith.Path.V1.Platform.Feature.DisabledModels {
    public func replace(model: String? = nil) async throws(LangSmith.Failure) {
        try await self.contract.v1.platform.features.disabledModels.replace(feature: self.feature, LangSmithContracts4.V1.Platform.Features.DisabledModels.Request.Replace(model: model))
    }
}
