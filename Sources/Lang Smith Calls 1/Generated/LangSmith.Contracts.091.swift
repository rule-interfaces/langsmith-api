public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import Lang_Smith_Types

extension LangSmithContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts.API.Oauth.Revoke.RequestValues.CallAsFunction) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.Oauth.Revoke: HTTP.Interface {}

extension LangSmithContracts.API.Oauth.Revoke.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth/revoke"
        HTTP.Body.multipart(LangSmithContracts.API.Oauth.Revoke.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.Oauth.Revoke {
    public enum RequestValues {}
}

extension LangSmithContracts.API.Oauth.Revoke.RequestValues {
    public struct CallAsFunction: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension LangSmithContracts.API.Oauth.Revoke.RequestValues.CallAsFunction {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(token: values.token)
    }

    public var values: Values { .init(token: token) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension LangSmithContracts.API.Oauth.Revoke.RequestValues.CallAsFunction {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
