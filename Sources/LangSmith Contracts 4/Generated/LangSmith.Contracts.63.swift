public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var agentVersions: LangSmithContracts4.V1.Platform.Sessions.AgentVersions { get }
            var issuesAgent: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent { get }
            var issues: LangSmithContracts4.V1.Platform.Sessions.Issues { get }
            var users: LangSmithContracts4.V1.Platform.Sessions.Users { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions: HTTP.Interface {}
