public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scim: Scim.Interface, Sendable {
        public protocol Interface {
            var tokens: LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Scim: HTTP.Interface {}
