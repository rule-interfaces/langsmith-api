public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.AiSearch {
    public struct Parse: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.AiSearch {
    public var parse: LangSmith.Path.V2.AiSearch.Parse { .init(contract: contract) }
}

extension LangSmith.Path.V2.AiSearch.Parse {
    public func callAsFunction(
        aiSearch: String,
        projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        allowClarification: Bool? = nil,
        scope: LangSmithContracts.API.V2.AiSearch.Parse.RequestValues.CallAsFunction.Scope? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.QueryAISearchParseResponse {
        try await self.contract.v2.aiSearch.parse(
            LangSmithContracts.API.V2.AiSearch.Parse.RequestValues.CallAsFunction(aiSearch: aiSearch, projectIds: projectIds, allowClarification: allowClarification, scope: scope)
        )
    }
}
