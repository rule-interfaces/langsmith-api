public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs.Delete {
    public struct Traces: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs.Delete {
    public var traces: LangSmith.Path.V1.Runs.Delete.Traces { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Delete.Traces {
    public func create(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, traceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.runs.delete.traces.create(LangSmithContracts2.V1.Runs.Delete.Traces.Request.Create(sessionId: sessionId, traceIds: traceIds))
    }
}
