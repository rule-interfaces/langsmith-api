public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.V2.Public {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var query: LangSmithContracts.API.V2.Public.Runs.Query { get }
        }
    }
}

extension LangSmithContracts.API.V2.Public.Runs: HTTP.Interface {}

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            var threads: LangSmithContracts.API.V2.Public.Threads { get }
            var run: LangSmithContracts.API.V2.Public.Run { get }
            var runs: LangSmithContracts.API.V2.Public.Runs { get }
        }
    }
}

extension LangSmithContracts.API.V2.Public: HTTP.Interface {}
