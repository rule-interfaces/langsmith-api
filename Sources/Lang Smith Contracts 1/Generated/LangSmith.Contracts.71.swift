public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension LangSmithContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orgs: Orgs.Interface, Sendable {
        public protocol Interface {
            var ttlSettings: LangSmithContracts1.V1.Orgs.TtlSettings { get }
            var current: LangSmithContracts1.V1.Orgs.Current { get }
            var deletion: LangSmithContracts1.V1.Orgs.Deletion { get }
            var permissions: LangSmithContracts1.V1.Orgs.Permissions { get }
            var pending: LangSmithContracts1.V1.Orgs.Pending { get }
            var members: LangSmithContracts1.V1.Orgs.Members { get }
            func list(_ query: LangSmithContracts1.V1.Orgs.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.OrganizationListItem]
            func create(_ request: LangSmithContracts1.V1.Orgs.Request.Create) async throws(LangSmith.Failure) -> LangSmith.OrganizationPGSchemaSlim
            func delete(
                organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts1.V1.Orgs.Reply.DeleteHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension LangSmithContracts1.V1.Orgs: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs"
        HTTP.Query.form(LangSmithContracts1.V1.Orgs.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts1.V1.Orgs.Reply.DeleteHeaders>, HTTP.Reply.Nothing>, LangSmith.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts1.V1.Orgs.Reply.DeleteHeaders.self), HTTP.Reply.Nothing()), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts1.V1.Orgs {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var skipCreate: Bool?
        public var includeTier: Bool?
        public var includeAll: Bool?
        public var includeNeedingSignIn: Bool?

        public init(skipCreate: Bool? = nil, includeTier: Bool? = nil, includeAll: Bool? = nil, includeNeedingSignIn: Bool? = nil) {
            self.skipCreate = skipCreate
            self.includeTier = includeTier
            self.includeAll = includeAll
            self.includeNeedingSignIn = includeNeedingSignIn
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var isPersonal: Bool
        public var securityContact: Coder::Coder.Text<Email::Email.Address>?

        public init(displayName: String, isPersonal: Bool, securityContact: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.displayName = displayName
            self.isPersonal = isPersonal
            self.securityContact = securityContact
        }
    }
}

extension LangSmithContracts1.V1.Orgs {
    public enum Reply {}
}

extension LangSmithContracts1.V1.Orgs.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Reply.DeleteHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts1.V1.Orgs.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
