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

extension LangSmithContracts.API.Oauth.Authorize {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Approve: Approve.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts.API.Oauth.Authorize.Approve.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> [String: String]
        }
    }
}

extension LangSmithContracts.API.Oauth.Authorize.Approve: HTTP.Interface {}

extension LangSmithContracts.API.Oauth.Authorize.Approve.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth/authorize/approve"
        HTTP.Body.multipart(LangSmithContracts.API.Oauth.Authorize.Approve.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.Oauth.Authorize.Approve {
    public enum RequestValues {}
}

extension LangSmithContracts.API.Oauth.Authorize.Approve.RequestValues {
    public struct CallAsFunction: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var organizationId: String
        public var clientId: String
        public var redirectUri: String
        public var codeChallenge: String
        public var codeChallengeMethod: String
        public var workspaceId: String?
        public var state: String?

        public init(organizationId: String, clientId: String, redirectUri: String, codeChallenge: String, codeChallengeMethod: String, workspaceId: String? = nil, state: String? = nil) {
            self.organizationId = organizationId
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.workspaceId = workspaceId
            self.state = state
        }
    }
}

extension LangSmithContracts.API.Oauth.Authorize.Approve.RequestValues.CallAsFunction {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            organizationId: values.organizationId,
            clientId: values.clientId,
            redirectUri: values.redirectUri,
            codeChallenge: values.codeChallenge,
            codeChallengeMethod: values.codeChallengeMethod,
            workspaceId: values.workspaceId,
            state: values.state
        )
    }

    public var values: Values {
        .init(
            organizationId: organizationId,
            clientId: clientId,
            redirectUri: redirectUri,
            codeChallenge: codeChallenge,
            codeChallengeMethod: codeChallengeMethod,
            workspaceId: workspaceId,
            state: state
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension LangSmithContracts.API.Oauth.Authorize.Approve.RequestValues.CallAsFunction {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var organizationId: String
        public var clientId: String
        public var redirectUri: String
        public var codeChallenge: String
        public var codeChallengeMethod: String
        public var workspaceId: String?
        public var state: String?

        public init(organizationId: String, clientId: String, redirectUri: String, codeChallenge: String, codeChallengeMethod: String, workspaceId: String? = nil, state: String? = nil) {
            self.organizationId = organizationId
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.workspaceId = workspaceId
            self.state = state
        }
    }
}
