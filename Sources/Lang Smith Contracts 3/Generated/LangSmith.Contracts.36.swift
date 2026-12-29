public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.ServiceAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FederationRules: FederationRules.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.FederationRuleList
            func create(
                serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.ServiceAccounts.FederationRules.Reply.CreateHeaders, LangSmith.FederationRule>
            func get(serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.FederationRule
            func update(
                serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.FederationRule
            func delete(serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules: HTTP.Interface {}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "federation-rules"
        HTTP.Query.form(LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request.ListQuery.self)
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "federation-rules"
        HTTP.Body.json(LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts3.V1.ServiceAccounts.FederationRules.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.FederationRule.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts3.V1.ServiceAccounts.FederationRules.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.FederationRule.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "federation-rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "federation-rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "federation-rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules {
    public enum Request {}
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var oidcIntegrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var subject: String
        public var claims: [String: String]?
        public var isEnabled: Bool?

        public init(displayName: String, oidcIntegrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, subject: String, claims: [String: String]? = nil, isEnabled: Bool? = nil) {
            self.displayName = displayName
            self.oidcIntegrationId = oidcIntegrationId
            self.subject = subject
            self.claims = claims
            self.isEnabled = isEnabled
        }
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var isEnabled: Bool?

        public init(displayName: String? = nil, isEnabled: Bool? = nil) {
            self.displayName = displayName
            self.isEnabled = isEnabled
        }
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules {
    public enum Reply {}
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts3.V1.ServiceAccounts.FederationRules.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
