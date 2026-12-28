public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var agents: LangSmithContracts4.V1.Fleet.Usage.Agents { get }
            var users: LangSmithContracts4.V1.Fleet.Usage.Users { get }
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Usage: HTTP.Interface {}
