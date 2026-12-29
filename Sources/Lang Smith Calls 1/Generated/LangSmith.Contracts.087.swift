public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types

extension LangSmithContracts.API.Oauth.Device {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts.API.Oauth.Device.Authorize.Request.Create) async throws(LangSmith.Failure) -> [String: String]
        }
    }
}

extension LangSmithContracts.API.Oauth.Device.Authorize: HTTP.Interface {}

extension LangSmithContracts.API.Oauth.Device.Authorize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth/device/authorize"
        HTTP.Body.multipart(LangSmithContracts.API.Oauth.Device.Authorize.Request.Create.self)
    }
}

extension LangSmithContracts.API.Oauth.Device.Authorize {
    public enum Request {}
}

extension LangSmithContracts.API.Oauth.Device.Authorize.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var organizationId: String
        public var userCode: String
        public var workspaceId: String?

        public init(organizationId: String, userCode: String, workspaceId: String? = nil) {
            self.organizationId = organizationId
            self.userCode = userCode
            self.workspaceId = workspaceId
        }
    }
}

extension LangSmithContracts.API.Oauth.Device.Authorize.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(organizationId: values.organizationId, userCode: values.userCode, workspaceId: values.workspaceId)
    }

    public var values: Values { .init(organizationId: organizationId, userCode: userCode, workspaceId: workspaceId) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension LangSmithContracts.API.Oauth.Device.Authorize.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var organizationId: String
        public var userCode: String
        public var workspaceId: String?

        public init(organizationId: String, userCode: String, workspaceId: String? = nil) {
            self.organizationId = organizationId
            self.userCode = userCode
            self.workspaceId = workspaceId
        }
    }
}
