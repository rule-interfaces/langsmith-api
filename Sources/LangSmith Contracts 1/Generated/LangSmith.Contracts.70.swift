public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts1.V1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var basic: LangSmithContracts1.V1.Orgs.Members.Basic { get }
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Members: HTTP.Interface {}
