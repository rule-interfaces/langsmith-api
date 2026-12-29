public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2 {
    public struct Session: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2 {
    public func session(_ sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V2.Session { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V2.Session {
    public func get(includeStats: Bool? = nil, statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(LangSmith.Failure) -> LangSmith.Session {
        try await self.contract.v2.sessions.get(sessionId: self.sessionId, LangSmithContracts.API.V2.Sessions.Request.GetQuery(includeStats: includeStats, statsStartTime: statsStartTime))
    }

    public func update(
        defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        description: String? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        extra: JSON? = nil,
        longlivedTtlDays: Int64? = nil,
        name: String? = nil,
        traceTier: LangSmithContracts.API.V2.Sessions.Request.Update.TraceTier? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.Session {
        try await self.contract.v2.sessions.update(
            sessionId: self.sessionId,
            LangSmithContracts.API.V2.Sessions.Request.Update(
                defaultDatasetId: defaultDatasetId,
                description: description,
                endTime: endTime,
                extra: extra,
                longlivedTtlDays: longlivedTtlDays,
                name: name,
                traceTier: traceTier
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v2.sessions.delete(sessionId: self.sessionId) }
}
