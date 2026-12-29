public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts.API.Oauth.Device {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Code: Code.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts.API.Oauth.Device.Code.Request.Create) async throws(LangSmith.Failure) -> LangSmith.OauthDeviceCodeResponse
        }
    }
}

extension LangSmithContracts.API.Oauth.Device.Code: HTTP.Interface {}

extension LangSmithContracts.API.Oauth.Device.Code.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth/device/code"
        HTTP.Body.multipart(LangSmithContracts.API.Oauth.Device.Code.Request.Create.self)
    }
}

extension LangSmithContracts.API.Oauth.Device.Code {
    public enum Request {}
}

extension LangSmithContracts.API.Oauth.Device.Code.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var clientId: String

        public init(clientId: String) {
            self.clientId = clientId
        }
    }
}

extension LangSmithContracts.API.Oauth.Device.Code.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(clientId: values.clientId)
    }

    public var values: Values { .init(clientId: clientId) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension LangSmithContracts.API.Oauth.Device.Code.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var clientId: String

        public init(clientId: String) {
            self.clientId = clientId
        }
    }
}
