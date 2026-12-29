public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.ModelPriceMap {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ModelPriceMap {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.ModelPriceMap.Item { .init(contract: contract, id: id) }
}

extension LangSmith.Path.V1.ModelPriceMap.Item {
    public func get() async throws(LangSmith.Failure) -> LangSmith.ModelPriceMap { try await self.contract.v1.modelPriceMap.get(id: self.id) }

    public func replace(
        name: String,
        promptCost: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.PromptCost,
        completionCost: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.CompletionCost,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        matchPath: [String]? = nil,
        matchPattern: String? = nil,
        modelConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        promptCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.PromptCostDetails]? = nil,
        completionCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Replace.CompletionCostDetails]? = nil,
        provider: String? = nil,
        promptTokensAbove: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ModelPriceMap {
        try await self.contract.v1.modelPriceMap.replace(
            id: self.id,
            LangSmithContracts3.V1.ModelPriceMap.Request.Replace(
                name: name,
                promptCost: promptCost,
                completionCost: completionCost,
                startTime: startTime,
                matchPath: matchPath,
                matchPattern: matchPattern,
                modelConfigId: modelConfigId,
                promptCostDetails: promptCostDetails,
                completionCostDetails: completionCostDetails,
                provider: provider,
                promptTokensAbove: promptTokensAbove
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) -> JSON? { try await self.contract.v1.modelPriceMap.delete(id: self.id).body }

    public func deleteReply() async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, JSON?> { try await self.contract.v1.modelPriceMap.delete(id: self.id) }
}
