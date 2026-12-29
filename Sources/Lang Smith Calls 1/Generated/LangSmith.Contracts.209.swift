public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Runs {
    public struct GenerateQuery: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs {
    public var generateQuery: LangSmith.Path.V1.Runs.GenerateQuery { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.GenerateQuery {
    public func callAsFunction(
        query: String,
        feedbackKeys: [LangSmithContracts2.V1.Runs.GenerateQuery.RequestValues.CallAsFunction.FeedbackKeys]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ResponseBodyForRunsGenerateQuery {
        try await self.contract.v1.runs.generateQuery(LangSmithContracts2.V1.Runs.GenerateQuery.RequestValues.CallAsFunction(query: query, feedbackKeys: feedbackKeys))
    }
}
