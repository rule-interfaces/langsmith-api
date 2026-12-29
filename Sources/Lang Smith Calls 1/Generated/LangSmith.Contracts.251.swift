public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1 {
    public struct ModelPriceMap: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var modelPriceMap: LangSmith.Path.V1.ModelPriceMap { .init(contract: contract) }
}

extension LangSmith.Path.V1.ModelPriceMap {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        q: String? = nil,
        provider: [String]? = nil,
        sortBy: String? = nil,
        sortOrder: LangSmithContracts3.V1.ModelPriceMap.Request.ListQuery.SortOrder? = nil,
        modelConfigId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.ModelPriceMap] {
        try await self.contract.v1.modelPriceMap.list(
            LangSmithContracts3.V1.ModelPriceMap.Request.ListQuery(offset: offset, limit: limit, q: q, provider: provider, sortBy: sortBy, sortOrder: sortOrder, modelConfigId: modelConfigId)
        )
    }

    public func create(
        name: String,
        promptCost: LangSmithContracts3.V1.ModelPriceMap.Request.Create.PromptCost,
        completionCost: LangSmithContracts3.V1.ModelPriceMap.Request.Create.CompletionCost,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        matchPath: [String]? = nil,
        matchPattern: String? = nil,
        modelConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        promptCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Create.PromptCostDetails]? = nil,
        completionCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Create.CompletionCostDetails]? = nil,
        provider: String? = nil,
        promptTokensAbove: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ModelPriceMap {
        try await self.contract.v1.modelPriceMap.create(
            LangSmithContracts3.V1.ModelPriceMap.Request.Create(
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
        ).body
    }

    public func createReply(
        name: String,
        promptCost: LangSmithContracts3.V1.ModelPriceMap.Request.Create.PromptCost,
        completionCost: LangSmithContracts3.V1.ModelPriceMap.Request.Create.CompletionCost,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        matchPath: [String]? = nil,
        matchPattern: String? = nil,
        modelConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        promptCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Create.PromptCostDetails]? = nil,
        completionCostDetails: [String: LangSmithContracts3.V1.ModelPriceMap.Request.Create.CompletionCostDetails]? = nil,
        provider: String? = nil,
        promptTokensAbove: Int64? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.ModelPriceMap.Reply.CreateHeaders, LangSmith.ModelPriceMap> {
        try await self.contract.v1.modelPriceMap.create(
            LangSmithContracts3.V1.ModelPriceMap.Request.Create(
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
}
