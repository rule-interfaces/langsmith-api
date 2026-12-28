public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Traces: Traces.Interface, Sendable {
        public protocol Interface {
            var query: LangSmithContracts.API.V2.Traces.Query { get }
            var runs: LangSmithContracts.API.V2.Traces.Runs { get }
        }
    }
}

extension LangSmithContracts.API.V2.Traces: HTTP.Interface {}
