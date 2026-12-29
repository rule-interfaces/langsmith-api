public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Session {
    public struct View: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session {
    public func view(_ viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Session.View { .init(contract: contract, sessionId: sessionId, viewId: viewId) }
}

extension LangSmith.Path.V1.Session.View {
    public func get() async throws(LangSmith.Failure) -> LangSmith.FilterView { try await self.contract.v1.sessions.views.get(sessionId: self.sessionId, viewId: self.viewId) }

    public func update(
        description: String? = nil,
        displayName: String? = nil,
        duration: String? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterString: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        syntaxVersion: Int64? = nil,
        threadFilterString: String? = nil,
        traceFilterString: String? = nil,
        treeFilterString: String? = nil,
        type: LangSmithContracts1.V1.Sessions.Views.Request.Update.TypeValue? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.FilterView {
        try await self.contract.v1.sessions.views.update(
            sessionId: self.sessionId,
            viewId: self.viewId,
            LangSmithContracts1.V1.Sessions.Views.Request.Update(
                description: description,
                displayName: displayName,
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

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.sessions.views.delete(sessionId: self.sessionId, viewId: self.viewId) }
}
