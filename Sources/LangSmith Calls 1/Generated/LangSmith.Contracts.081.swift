public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AwsMarketplace: AwsMarketplace.Interface, Sendable {
        public protocol Interface {
            var register: LangSmithContracts.API.AwsMarketplace.Register { get }
        }
    }
}

extension LangSmithContracts.API.AwsMarketplace: HTTP.Interface {}
