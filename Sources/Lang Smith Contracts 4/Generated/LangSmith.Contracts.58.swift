public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func rollSecret(sessionId: String, id: String) async throws(LangSmith.Failure) -> LangSmith.TracerSessionIssuesAgentWebhooksIssuesAgentWebhook
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Webhooks: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Webhooks.RollSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/sessions"
        \.sessionId
        "issues-agent/webhooks"
        \.id
        "roll-secret"
    }
}
