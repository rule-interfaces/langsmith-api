public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fleet: Fleet.Interface, Sendable {
        public protocol Interface {
            var agents: LangSmithContracts4.V1.Fleet.Agents { get }
            var orgs: LangSmithContracts4.V1.Fleet.Orgs { get }
            var secrets: LangSmithContracts4.V1.Fleet.Secrets { get }
            var tenants: LangSmithContracts4.V1.Fleet.Tenants { get }
            var threads: LangSmithContracts4.V1.Fleet.Threads { get }
            var usage: LangSmithContracts4.V1.Fleet.Usage { get }
            var users: LangSmithContracts4.V1.Fleet.Users { get }
        }
    }
}

extension LangSmithContracts4.V1.Fleet: HTTP.Interface {}
