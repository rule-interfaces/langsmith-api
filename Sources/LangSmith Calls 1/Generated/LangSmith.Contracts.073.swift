public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.V2.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Current: Current.Interface, Sendable {
        public protocol Interface {
            var secrets: LangSmithContracts.API.V2.Workspaces.Current.Secrets { get }
        }
    }
}

extension LangSmithContracts.API.V2.Workspaces.Current: HTTP.Interface {}
