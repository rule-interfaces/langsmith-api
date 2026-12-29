public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentVersions: AgentVersions.Interface, Sendable {
        public protocol Interface {
            func list(sessionId: String) async throws(LangSmith.Failure) -> [LangSmith.TracerSessionsAgentVersionResponse]
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.AgentVersions: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Sessions.AgentVersions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/sessions"
        \.sessionId
        "agent-versions"
    }
}
