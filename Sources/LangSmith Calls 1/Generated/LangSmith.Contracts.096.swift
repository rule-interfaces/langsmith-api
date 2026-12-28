public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orgs: Orgs.Interface, Sendable {
        public protocol Interface {
            var current: LangSmithContracts.API.Orgs.Current { get }
        }
    }
}

extension LangSmithContracts.API.Orgs: HTTP.Interface {}
