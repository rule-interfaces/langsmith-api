public import JSON
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Repos.Item {
    public struct Job: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
        package let jobId: String
    }
}

extension LangSmith.Path.V1.Repos.Item {
    public func job(_ jobId: String) -> LangSmith.Path.V1.Repos.Item.Job { .init(contract: contract, owner: owner, repo: repo, jobId: jobId) }
}

extension LangSmith.Path.V1.Repos.Item.Job {
    public func get() async throws(LangSmith.Failure) -> LangSmith.PromptOptimizationJobWithLogs {
        try await self.contract.v1.repos.optimizationJobs.get(owner: self.owner, repo: self.repo, jobId: self.jobId)
    }

    public func update(
        status: LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Update.Status? = nil,
        result: LangSmith.PromptOptimizationResult? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.PromptOptimizationJob {
        try await self.contract.v1.repos.optimizationJobs.update(
            owner: self.owner,
            repo: self.repo,
            jobId: self.jobId,
            LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Update(status: status, result: result)
        )
    }

    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.repos.optimizationJobs.delete(owner: self.owner, repo: self.repo, jobId: self.jobId) }
}
