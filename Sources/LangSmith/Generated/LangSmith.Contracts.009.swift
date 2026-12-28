public import LangSmith_Calls_1
import LangSmith_Contracts_4
public import LangSmith_Types
public import LangSmith_Types_2

extension LangSmith.Path.V1.Platform.Sessions.Item.Issues {
    public struct Views: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
    }
}

extension LangSmith.Path.V1.Platform.Sessions.Item.Issues {
    public var views: LangSmith.Path.V1.Platform.Sessions.Item.Issues.Views { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Platform.Sessions.Item.Issues.Views {
    public func get() async throws(LangSmith.Failure) -> LangSmith.IssuesListViewsResponse { try await self.contract.v1.platform.sessions.issues.views.get(sessionId: self.sessionId) }
}
