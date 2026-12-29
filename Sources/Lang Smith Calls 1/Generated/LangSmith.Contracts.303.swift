public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Repos.Item.Job {
    public struct Log: Sendable {
        package let contract: LangSmithContracts.API
        package let owner: String
        package let repo: String
        package let jobId: String
        package let logId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Repos.Item.Job {
    public func log(_ logId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Repos.Item.Job.Log { .init(contract: contract, owner: owner, repo: repo, jobId: jobId, logId: logId) }
}

extension LangSmith.Path.V1.Repos.Item.Job.Log {
    public func get() async throws(LangSmith.Failure) -> LangSmith.PromptOptimizationJobLog {
        try await self.contract.v1.repos.optimizationJobs.logs.get(owner: self.owner, repo: self.repo, jobId: self.jobId, logId: self.logId)
    }

    public func delete() async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.repos.optimizationJobs.logs.delete(owner: self.owner, repo: self.repo, jobId: self.jobId, logId: self.logId)
    }
}
