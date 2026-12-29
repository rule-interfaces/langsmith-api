public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Session {
    public struct Metadata: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session {
    public var metadata: LangSmith.Path.V1.Session.Metadata { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Session.Metadata {
    public func get(
        metadataKeys: [String]? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        k: Int64? = nil,
        rootRunsOnly: Bool? = nil
    ) async throws(LangSmith.Failure) -> [String: [String]] {
        try await self.contract.v1.sessions.metadata.get(
            sessionId: self.sessionId,
            LangSmithContracts1.V1.Sessions.Metadata.Request.GetQuery(metadataKeys: metadataKeys, startTime: startTime, k: k, rootRunsOnly: rootRunsOnly)
        )
    }
}
