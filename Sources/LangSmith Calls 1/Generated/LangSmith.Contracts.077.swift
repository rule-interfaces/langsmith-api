public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var aiSearch: LangSmithContracts.API.V2.AiSearch { get }
            var customApps: LangSmithContracts.API.V2.CustomApps { get }
            var datasets: LangSmithContracts.API.V2.Datasets { get }
            var platform: LangSmithContracts.API.V2.Platform { get }
            var playgroundSettings: LangSmithContracts.API.V2.PlaygroundSettings { get }
            var `public`: LangSmithContracts.API.V2.Public { get }
            var runs: LangSmithContracts.API.V2.Runs { get }
            var sandboxes: LangSmithContracts.API.V2.Sandboxes { get }
            var sessions: LangSmithContracts.API.V2.Sessions { get }
            var threads: LangSmithContracts.API.V2.Threads { get }
            var traces: LangSmithContracts.API.V2.Traces { get }
            var workspaces: LangSmithContracts.API.V2.Workspaces { get }
            var sql: LangSmithContracts.API.V2.Sql { get }
        }
    }
}

extension LangSmithContracts.API.V2: HTTP.Interface {}
