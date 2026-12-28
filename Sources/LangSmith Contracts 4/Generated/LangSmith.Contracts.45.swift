public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var accessPolicies: LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Roles: HTTP.Interface {}
