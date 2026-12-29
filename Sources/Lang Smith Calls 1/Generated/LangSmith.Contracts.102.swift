public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Current: Current.Interface, Sendable {
        public protocol Interface {
            var ttlSettings: LangSmithContracts.API.Workspaces.Current.TtlSettings { get }
        }
    }
}

extension LangSmithContracts.API.Workspaces.Current: HTTP.Interface {}
