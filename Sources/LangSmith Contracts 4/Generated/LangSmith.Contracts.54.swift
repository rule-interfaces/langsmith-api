public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orgs: Orgs.Interface, Sendable {
        public protocol Interface {
            var current: LangSmithContracts4.V1.Platform.Orgs.Current { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs: HTTP.Interface {}
