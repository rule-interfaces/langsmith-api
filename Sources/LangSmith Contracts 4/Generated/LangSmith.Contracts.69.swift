public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentBuilder: AgentBuilder.Interface, Sendable {
        public protocol Interface {
            var integrations: LangSmithContracts4.V1.AgentBuilder.Integrations { get }
        }
    }
}

extension LangSmithContracts4.V1.AgentBuilder: HTTP.Interface {}
