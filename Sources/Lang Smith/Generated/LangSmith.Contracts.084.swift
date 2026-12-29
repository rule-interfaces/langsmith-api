public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Session.View {
    public struct Rename: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session.View {
    public var rename: LangSmith.Path.V1.Session.View.Rename { .init(contract: contract, sessionId: sessionId, viewId: viewId) }
}

extension LangSmith.Path.V1.Session.View.Rename {
    public func update(displayName: String, description: String? = nil) async throws(LangSmith.Failure) -> LangSmith.FilterView {
        try await self.contract.v1.sessions.views.rename.update(
            sessionId: self.sessionId,
            viewId: self.viewId,
            LangSmithContracts1.V1.Sessions.Views.Rename.Request.Update(displayName: displayName, description: description)
        )
    }
}
