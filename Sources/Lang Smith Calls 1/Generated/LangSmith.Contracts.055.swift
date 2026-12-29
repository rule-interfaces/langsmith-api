public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.V2.Sandboxes.Execute {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            var kill: LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Kill { get }
            var resume: LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Resume { get }
            var start: LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Start { get }
            var stdin: LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin { get }
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream: HTTP.Interface {}
