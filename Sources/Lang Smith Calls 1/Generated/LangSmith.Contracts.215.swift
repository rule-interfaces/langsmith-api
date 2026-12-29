public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs {
    public struct Delete: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs {
    public var delete: LangSmith.Path.V1.Runs.Delete { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Delete {
    public func callAsFunction(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, traceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.runs.delete(LangSmithContracts2.V1.Runs.Delete.RequestValues.CallAsFunction(sessionId: sessionId, traceIds: traceIds))
    }
}
