public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            var query: LangSmithContracts.API.V2.Threads.Query { get }
            var stats: LangSmithContracts.API.V2.Threads.Stats { get }
            var share: LangSmithContracts.API.V2.Threads.Share { get }
            var traces: LangSmithContracts.API.V2.Threads.Traces { get }
        }
    }
}

extension LangSmithContracts.API.V2.Threads: HTTP.Interface {}
