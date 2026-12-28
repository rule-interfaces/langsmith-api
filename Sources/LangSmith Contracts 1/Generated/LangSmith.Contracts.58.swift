public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var loginMethods: LangSmithContracts1.V1.Orgs.Current.User.LoginMethods { get }
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.User: HTTP.Interface {}
