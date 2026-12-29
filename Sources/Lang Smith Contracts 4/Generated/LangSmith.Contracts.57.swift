public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Overview: Overview.Interface, Sendable {
        public protocol Interface {
            func update(
                sessionId: String,
                _ request: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Overview.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.AgentSaveOverviewResponse
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Overview: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Overview.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/sessions"
        \.sessionId
        "issues-agent/overview"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Overview.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Overview {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Overview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var parentCommit: String?

        public init(content: String? = nil, parentCommit: String? = nil) {
            self.content = content
            self.parentCommit = parentCommit
        }
    }
}
