public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Session {
    public struct Views: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Session {
    public var views: LangSmith.Path.V2.Session.Views { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V2.Session.Views {
    public func list(
        type: LangSmithContracts.API.V2.Sessions.Views.Request.ListQuery.TypeValue? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ListFilterViewsResponse {
        try await self.contract.v2.sessions.views.list(sessionId: self.sessionId, LangSmithContracts.API.V2.Sessions.Views.Request.ListQuery(type: type, pageSize: pageSize, cursor: cursor))
    }
}
