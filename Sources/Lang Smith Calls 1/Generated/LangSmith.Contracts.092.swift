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

extension LangSmithContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts.API.Oauth.Token.Request.Create) async throws(LangSmith.Failure) -> LangSmith.OauthTokenResponse
        }
    }
}

extension LangSmithContracts.API.Oauth.Token: HTTP.Interface {}

extension LangSmithContracts.API.Oauth.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth/token"
        HTTP.Body.multipart(LangSmithContracts.API.Oauth.Token.Request.Create.self)
    }
}

extension LangSmithContracts.API.Oauth.Token {
    public enum Request {}
}

extension LangSmithContracts.API.Oauth.Token.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var grantType: String
        public var clientId: String
        public var code: String?
        public var codeVerifier: String?
        public var redirectUri: String?
        public var deviceCode: String?
        public var refreshToken: String?
        public var clientAssertionType: String?
        public var clientAssertion: String?

        public init(
            grantType: String,
            clientId: String,
            code: String? = nil,
            codeVerifier: String? = nil,
            redirectUri: String? = nil,
            deviceCode: String? = nil,
            refreshToken: String? = nil,
            clientAssertionType: String? = nil,
            clientAssertion: String? = nil
        ) {
            self.grantType = grantType
            self.clientId = clientId
            self.code = code
            self.codeVerifier = codeVerifier
            self.redirectUri = redirectUri
            self.deviceCode = deviceCode
            self.refreshToken = refreshToken
            self.clientAssertionType = clientAssertionType
            self.clientAssertion = clientAssertion
        }
    }
}

extension LangSmithContracts.API.Oauth.Token.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            grantType: values.grantType,
            clientId: values.clientId,
            code: values.code,
            codeVerifier: values.codeVerifier,
            redirectUri: values.redirectUri,
            deviceCode: values.deviceCode,
            refreshToken: values.refreshToken,
            clientAssertionType: values.clientAssertionType,
            clientAssertion: values.clientAssertion
        )
    }

    public var values: Values {
        .init(
            grantType: grantType,
            clientId: clientId,
            code: code,
            codeVerifier: codeVerifier,
            redirectUri: redirectUri,
            deviceCode: deviceCode,
            refreshToken: refreshToken,
            clientAssertionType: clientAssertionType,
            clientAssertion: clientAssertion
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension LangSmithContracts.API.Oauth.Token.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var grantType: String
        public var clientId: String
        public var code: String?
        public var codeVerifier: String?
        public var redirectUri: String?
        public var deviceCode: String?
        public var refreshToken: String?
        public var clientAssertionType: String?
        public var clientAssertion: String?

        public init(
            grantType: String,
            clientId: String,
            code: String? = nil,
            codeVerifier: String? = nil,
            redirectUri: String? = nil,
            deviceCode: String? = nil,
            refreshToken: String? = nil,
            clientAssertionType: String? = nil,
            clientAssertion: String? = nil
        ) {
            self.grantType = grantType
            self.clientId = clientId
            self.code = code
            self.codeVerifier = codeVerifier
            self.redirectUri = redirectUri
            self.deviceCode = deviceCode
            self.refreshToken = refreshToken
            self.clientAssertionType = clientAssertionType
            self.clientAssertion = clientAssertion
        }
    }
}
