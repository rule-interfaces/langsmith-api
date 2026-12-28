public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenants: Tenants.Interface, Sendable {
        public protocol Interface {
            var users: LangSmithContracts4.V1.Fleet.Tenants.Users { get }
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Tenants: HTTP.Interface {}
