public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.ShareToken.Datasets.Runs {
    public struct GenerateQuery: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken.Datasets.Runs {
    public var generateQuery: LangSmith.Path.V1.ShareToken.Datasets.Runs.GenerateQuery { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V1.ShareToken.Datasets.Runs.GenerateQuery {
    public func callAsFunction(
        query: String,
        feedbackKeys: [LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.RequestValues.CallAsFunction.FeedbackKeys]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ResponseBodyForRunsGenerateQuery {
        try await self.contract.v1.`public`.datasets.runs.generateQuery(
            shareToken: self.shareToken,
            LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.RequestValues.CallAsFunction(query: query, feedbackKeys: feedbackKeys)
        )
    }
}
