public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct Session: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func session(_ sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Session { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Session {
    public func dashboard(
        timezone: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        stride: LangSmith.TimedeltaInput? = nil,
        omitData: Bool? = nil,
        groupBy: LangSmith.RunStatsGroupBy? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSection {
        try await self.contract.v1.sessions.dashboard(
            sessionId: self.sessionId,
            LangSmithContracts1.V1.Sessions.Request.Dashboard(timezone: timezone, startTime: startTime, endTime: endTime, stride: stride, omitData: omitData, groupBy: groupBy)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(includeStats: Bool? = nil, statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(LangSmith.Failure) -> LangSmith.TracerSession {
        try await self.contract.v1.sessions.get(sessionId: self.sessionId, LangSmithContracts1.V1.Sessions.Request.GetQuery(includeStats: includeStats, statsStartTime: statsStartTime))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        name: String? = nil,
        description: String? = nil,
        defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        extra: JSON? = nil,
        traceTier: LangSmithContracts1.V1.Sessions.Request.Update.TraceTier? = nil,
        longlivedTtlDays: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.TracerSession {
        try await self.contract.v1.sessions.update(
            sessionId: self.sessionId,
            LangSmithContracts1.V1.Sessions.Request.Update(
                name: name,
                description: description,
                defaultDatasetId: defaultDatasetId,
                endTime: endTime,
                extra: extra,
                traceTier: traceTier,
                longlivedTtlDays: longlivedTtlDays
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) { _ = try await self.contract.v1.sessions.delete(sessionId: self.sessionId) }

    public func deleteReply() async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts1.V1.Sessions.Reply.DeleteSessionIdHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v1.sessions.delete(sessionId: self.sessionId)
    }
}
