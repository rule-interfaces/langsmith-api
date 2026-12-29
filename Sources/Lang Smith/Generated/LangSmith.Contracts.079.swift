public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Session {
    public struct Job: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session {
    public func job(_ jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Session.Job { .init(contract: contract, sessionId: sessionId, jobId: jobId) }
}

extension LangSmith.Path.V1.Session.Job {
    public func get() async throws(LangSmith.Failure) -> LangSmith.GetRunClusteringJobResponse { try await self.contract.v1.sessions.insights.get(sessionId: self.sessionId, jobId: self.jobId) }

    public func update(name: String) async throws(LangSmith.Failure) -> LangSmith.UpdateRunClusteringJobResponse {
        try await self.contract.v1.sessions.insights.update(sessionId: self.sessionId, jobId: self.jobId, LangSmithContracts1.V1.Sessions.Insights.Request.Update(name: name))
    }

    public func delete() async throws(LangSmith.Failure) -> LangSmith.DeleteRunClusteringJobResponse {
        try await self.contract.v1.sessions.insights.delete(sessionId: self.sessionId, jobId: self.jobId)
    }
}
