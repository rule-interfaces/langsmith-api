public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Device: Device.Interface, Sendable {
        public protocol Interface {
            var authorize: LangSmithContracts.API.Oauth.Device.Authorize { get }
            var code: LangSmithContracts.API.Oauth.Device.Code { get }
        }
    }
}

extension LangSmithContracts.API.Oauth.Device: HTTP.Interface {}
