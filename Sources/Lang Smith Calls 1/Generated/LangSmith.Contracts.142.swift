public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Orgs.Current {
    public struct ModelPriceMap: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var modelPriceMap: LangSmith.Path.V1.Orgs.Current.ModelPriceMap { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.ModelPriceMap {
    public func list(
        pageSize: Int64? = nil,
        cursor: String? = nil,
        modelConfigId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ModelPriceMapListResponse {
        try await self.contract.v1.orgs.current.modelPriceMap.list(
            LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Request.ListQuery(pageSize: pageSize, cursor: cursor, modelConfigId: modelConfigId)
        )
    }

    public func create(
        name: String,
        promptCost: LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Request.Create.PromptCost,
        completionCost: LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Request.Create.CompletionCost,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        matchPath: [String]? = nil,
        matchPattern: String? = nil,
        modelConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        promptCostDetails: [String: LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Request.Create.PromptCostDetails]? = nil,
        completionCostDetails: [String: LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Request.Create.CompletionCostDetails]? = nil,
        provider: String? = nil,
        promptTokensAbove: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ModelPriceMap {
        try await self.contract.v1.orgs.current.modelPriceMap.create(
            LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Request.Create(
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
        promptCost: LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Request.Create.PromptCost,
        completionCost: LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Request.Create.CompletionCost,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        matchPath: [String]? = nil,
        matchPattern: String? = nil,
        modelConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        promptCostDetails: [String: LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Request.Create.PromptCostDetails]? = nil,
        completionCostDetails: [String: LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Request.Create.CompletionCostDetails]? = nil,
        provider: String? = nil,
        promptTokensAbove: Int64? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Reply.CreateHeaders, LangSmith.ModelPriceMap> {
        try await self.contract.v1.orgs.current.modelPriceMap.create(
            LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Request.Create(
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
