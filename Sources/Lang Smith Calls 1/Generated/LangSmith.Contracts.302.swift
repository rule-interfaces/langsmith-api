public import JSON
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Repos.Item.Job {
    public struct Logs: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
        package let jobId: String
    }
}

extension LangSmith.Path.V1.Repos.Item.Job {
    public var logs: LangSmith.Path.V1.Repos.Item.Job.Logs { .init(contract: contract, owner: owner, repo: repo, jobId: jobId) }
}

extension LangSmith.Path.V1.Repos.Item.Job.Logs {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.PromptOptimizationJobLog] {
        try await self.contract.v1.repos.optimizationJobs.logs.list(owner: self.owner, repo: self.repo, jobId: self.jobId)
    }

    public func create(
        logType: LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Request.Create.LogType,
        message: String,
        data: JSON? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.PromptOptimizationJobLog {
        try await self.contract.v1.repos.optimizationJobs.logs.create(
            owner: self.owner,
            repo: self.repo,
            jobId: self.jobId,
            LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Request.Create(logType: logType, message: message, data: data)
        )
    }
}
