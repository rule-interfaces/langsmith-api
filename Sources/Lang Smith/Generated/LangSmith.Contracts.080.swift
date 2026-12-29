public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Session.Job {
    public struct Clusters: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session.Job {
    public var clusters: LangSmith.Path.V1.Session.Job.Clusters { .init(contract: contract, sessionId: sessionId, jobId: jobId) }
}
