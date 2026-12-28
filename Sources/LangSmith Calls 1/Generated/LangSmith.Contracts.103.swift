public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            var current: LangSmithContracts.API.Workspaces.Current { get }
        }
    }
}

extension LangSmithContracts.API.Workspaces: HTTP.Interface {}
