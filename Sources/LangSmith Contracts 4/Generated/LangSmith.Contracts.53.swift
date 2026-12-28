public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Current: Current.Interface, Sendable {
        public protocol Interface {
            var accessPolicies: LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies { get }
            var info: LangSmithContracts4.V1.Platform.Orgs.Current.Info { get }
            var members: LangSmithContracts4.V1.Platform.Orgs.Current.Members { get }
            var roles: LangSmithContracts4.V1.Platform.Orgs.Current.Roles { get }
            var scim: LangSmithContracts4.V1.Platform.Orgs.Current.Scim { get }
            var userGroups: LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current: HTTP.Interface {}
