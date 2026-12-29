public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts2.V1.Public {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var query: LangSmithContracts2.V1.Public.Runs.Query { get }
        }
    }
}

extension LangSmithContracts2.V1.Public.Runs: HTTP.Interface {}
