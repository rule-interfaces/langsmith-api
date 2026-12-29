public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Repos {
    public struct OptimizeJob: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Repos {
    public var optimizeJob: LangSmith.Path.V1.Repos.OptimizeJob { .init(contract: contract) }
}

extension LangSmith.Path.V1.Repos.OptimizeJob {
    public func callAsFunction(
        algorithm: LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction.Algorithm,
        config: LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction.Config,
        promptName: String
    ) async throws(LangSmith.Failure) -> LangSmith.OptimizePromptResponse {
        try await self.contract.v1.repos.optimizeJob(LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction(algorithm: algorithm, config: config, promptName: promptName))
    }
}
