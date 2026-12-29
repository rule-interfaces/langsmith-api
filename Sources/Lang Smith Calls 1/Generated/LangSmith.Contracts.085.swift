public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Lang_Smith_Types

extension LangSmithContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            var approve: LangSmithContracts.API.Oauth.Authorize.Approve { get }
            func get(_ query: LangSmithContracts.API.Oauth.Authorize.Request.GetQuery) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension LangSmithContracts.API.Oauth.Authorize: HTTP.Interface {}

extension LangSmithContracts.API.Oauth.Authorize.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "oauth/authorize"
        HTTP.Query.form(LangSmithContracts.API.Oauth.Authorize.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, LangSmith.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts.API.Oauth.Authorize {
    public enum Request {}
}

extension LangSmithContracts.API.Oauth.Authorize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var responseType: String
        public var clientId: String
        public var redirectUri: String
        public var codeChallenge: String
        public var codeChallengeMethod: String
        public var state: String?

        public init(responseType: String, clientId: String, redirectUri: String, codeChallenge: String, codeChallengeMethod: String, state: String? = nil) {
            self.responseType = responseType
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.state = state
        }
    }
}
