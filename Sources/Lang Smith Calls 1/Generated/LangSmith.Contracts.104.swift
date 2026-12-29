public import HTTP
public import HTTP_Router_Interface
public import Interface
import Lang_Smith_Contracts_1
import Lang_Smith_Contracts_2
import Lang_Smith_Contracts_3
import Lang_Smith_Contracts_4

extension LangSmithContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: LangSmithContracts.API.V1 { get }
            var wellKnown: LangSmithContracts.API.WellKnown { get }
            var v2: LangSmithContracts.API.V2 { get }
            var auth: LangSmithContracts.API.Auth { get }
            var awsMarketplace: LangSmithContracts.API.AwsMarketplace { get }
            var me: LangSmithContracts.API.Me { get }
            var oauth: LangSmithContracts.API.Oauth { get }
            var orgs: LangSmithContracts.API.Orgs { get }
            var repos: LangSmithContracts.API.Repos { get }
            var userinfo: LangSmithContracts.API.Userinfo { get }
            var workspaces: LangSmithContracts.API.Workspaces { get }
        }
    }
}

extension LangSmithContracts.API: HTTP.Interface {}
