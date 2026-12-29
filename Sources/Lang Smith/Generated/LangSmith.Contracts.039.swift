public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Feature {
    public struct Model: Sendable {
        package let contract: LangSmithContracts.API
        package let feature: String
        package let model: String
    }
}

extension LangSmith.Path.V1.Platform.Feature {
    public func model(_ model: String) -> LangSmith.Path.V1.Platform.Feature.Model { .init(contract: contract, feature: feature, model: model) }
}

extension LangSmith.Path.V1.Platform.Feature.Model {
    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.features.disabledModels.delete(feature: self.feature, model: self.model) }
}
