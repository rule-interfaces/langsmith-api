public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Repos.Item {
    public struct OptimizationJobs: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
    }
}

extension LangSmith.Path.V1.Repos.Item {
    public var optimizationJobs: LangSmith.Path.V1.Repos.Item.OptimizationJobs { .init(contract: contract, owner: owner, repo: repo) }
}

extension LangSmith.Path.V1.Repos.Item.OptimizationJobs {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.PromptOptimizationJob] { try await self.contract.v1.repos.optimizationJobs.list(owner: self.owner, repo: self.repo) }

    public func create(
        algorithm: LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create.Algorithm,
        config: LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create.Config
    ) async throws(LangSmith.Failure) -> LangSmith.PromptOptimizationJob {
        try await self.contract.v1.repos.optimizationJobs.create(owner: self.owner, repo: self.repo, LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create(algorithm: algorithm, config: config))
    }
}
