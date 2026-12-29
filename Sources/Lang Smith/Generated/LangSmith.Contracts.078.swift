public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Session {
    public struct Views: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session {
    public var views: LangSmith.Path.V1.Session.Views { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Session.Views {
    public func list(type: LangSmithContracts1.V1.Sessions.Views.Request.ListQuery.TypeValue? = nil) async throws(LangSmith.Failure) -> [LangSmith.FilterView] {
        try await self.contract.v1.sessions.views.list(sessionId: self.sessionId, LangSmithContracts1.V1.Sessions.Views.Request.ListQuery(type: type))
    }

    public func create(
        displayName: String,
        description: String? = nil,
        duration: String? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterString: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        syntaxVersion: Int64? = nil,
        threadFilterString: String? = nil,
        traceFilterString: String? = nil,
        treeFilterString: String? = nil,
        type: LangSmithContracts1.V1.Sessions.Views.Request.Create.TypeValue? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.FilterView {
        try await self.contract.v1.sessions.views.create(
            sessionId: self.sessionId,
            LangSmithContracts1.V1.Sessions.Views.Request.Create(
                displayName: displayName,
                description: description,
                duration: duration,
                endTime: endTime,
                filterString: filterString,
                startTime: startTime,
                syntaxVersion: syntaxVersion,
                threadFilterString: threadFilterString,
                traceFilterString: traceFilterString,
                treeFilterString: treeFilterString,
                type: type
            )
        )
    }
}
