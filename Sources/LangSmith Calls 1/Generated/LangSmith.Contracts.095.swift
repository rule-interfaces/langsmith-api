public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Current: Current.Interface, Sendable {
        public protocol Interface {
            var dataPlanes: LangSmithContracts.API.Orgs.Current.DataPlanes { get }
        }
    }
}

extension LangSmithContracts.API.Orgs.Current: HTTP.Interface {}
