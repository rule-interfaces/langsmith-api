public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Session.Job {
    public struct Cluster: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session.Job {
    public func cluster(_ clusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Session.Job.Cluster {
        .init(contract: contract, sessionId: sessionId, jobId: jobId, clusterId: clusterId)
    }
}

extension LangSmith.Path.V1.Session.Job.Cluster {
    public func get() async throws(LangSmith.Failure) -> LangSmith.GetRunClusterResponse {
        try await self.contract.v1.sessions.insights.clusters.get(sessionId: self.sessionId, jobId: self.jobId, clusterId: self.clusterId)
    }
}
