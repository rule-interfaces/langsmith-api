public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Runs {
    public struct Rules: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Runs {
    public var rules: LangSmith.Path.V2.Runs.Rules { .init(contract: contract) }
}

extension LangSmith.Path.V2.Runs.Rules {
    public func list(
        pageSize: Int64? = nil,
        cursor: String? = nil,
        projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        type: LangSmithContracts.API.V2.Runs.Rules.Request.ListQuery.TypeValue? = nil,
        nameContains: String? = nil,
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        includeBackfillProgress: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.RulesListResponse {
        try await self.contract.v2.runs.rules.list(
            LangSmithContracts.API.V2.Runs.Rules.Request.ListQuery(
                pageSize: pageSize,
                cursor: cursor,
                projectId: projectId,
                datasetId: datasetId,
                type: type,
                nameContains: nameContains,
                id: id,
                evaluatorId: evaluatorId,
                tagValueId: tagValueId,
                includeBackfillProgress: includeBackfillProgress
            )
        )
    }
}
