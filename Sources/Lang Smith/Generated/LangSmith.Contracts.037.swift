public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Feature {
    public struct DefaultModel: Sendable {
        package let contract: LangSmithContracts.API
        package let feature: String
    }
}

extension LangSmith.Path.V1.Platform.Feature {
    public var defaultModel: LangSmith.Path.V1.Platform.Feature.DefaultModel { .init(contract: contract, feature: feature) }
}

extension LangSmith.Path.V1.Platform.Feature.DefaultModel {
    public func replace(model: String? = nil) async throws(LangSmith.Failure) {
        try await self.contract.v1.platform.features.defaultModel.replace(feature: self.feature, LangSmithContracts4.V1.Platform.Features.DefaultModel.Request.Replace(model: model))
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.features.defaultModel.delete(feature: self.feature) }
}
