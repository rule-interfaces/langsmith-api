public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mcp: Mcp.Interface, Sendable {
        public protocol Interface {
            var tools: LangSmithContracts3.V1.Mcp.Tools { get }
            var proxy: LangSmithContracts3.V1.Mcp.Proxy { get }
        }
    }
}

extension LangSmithContracts3.V1.Mcp: HTTP.Interface {}
