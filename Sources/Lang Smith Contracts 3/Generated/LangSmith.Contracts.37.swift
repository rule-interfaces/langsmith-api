public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceAccounts: ServiceAccounts.Interface, Sendable {
        public protocol Interface {
            var federationRules: LangSmithContracts3.V1.ServiceAccounts.FederationRules { get }
            func list() async throws(LangSmith.Failure) -> [LangSmith.ServiceAccount]
            func create(_ request: LangSmithContracts3.V1.ServiceAccounts.Request.Create) async throws(LangSmith.Failure) -> LangSmith.ServiceAccountDetail
            func get(serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.ServiceAccountDetail
            func update(
                serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts3.V1.ServiceAccounts.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.ServiceAccountDetail
            func delete(serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.ServiceAccountDetail
            func apiKeys(
                serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts3.V1.ServiceAccounts.Request.ApiKeys
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.ServiceAccounts.Reply.ApiKeysHeaders, LangSmith.APIKeyCreateResponse>
        }
    }
}

extension LangSmithContracts3.V1.ServiceAccounts: HTTP.Interface {}

extension LangSmithContracts3.V1.ServiceAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/service-accounts"
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/service-accounts"
        HTTP.Body.json(LangSmithContracts3.V1.ServiceAccounts.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts3.V1.ServiceAccounts.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.ApiKeys: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/service-accounts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "api-keys"
        HTTP.Body.json(LangSmithContracts3.V1.ServiceAccounts.Request.ApiKeys.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts3.V1.ServiceAccounts.Reply.ApiKeysHeaders>, HTTP.Reply.JSON<LangSmith.APIKeyCreateResponse.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts3.V1.ServiceAccounts.Reply.ApiKeysHeaders.self), HTTP.Reply.JSON(LangSmith.APIKeyCreateResponse.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts3.V1.ServiceAccounts {
    public enum Request {}
}

extension LangSmithContracts3.V1.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var workspaces: LangSmithContracts3.V1.ServiceAccounts.Request.Create.Workspaces?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            name: String,
            workspaces: LangSmithContracts3.V1.ServiceAccounts.Request.Create.Workspaces? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.name = name
            self.workspaces = workspaces
            self.roleId = roleId
            self.orgRoleId = orgRoleId
        }
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workspaces: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            name: String? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            workspaces: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.name = name
            self.roleId = roleId
            self.orgRoleId = orgRoleId
            self.workspaces = workspaces
        }
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeys: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(description: String? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.description = description
            self.expiresAt = expiresAt
        }
    }
}

extension LangSmithContracts3.V1.ServiceAccounts {
    public enum Reply {}
}

extension LangSmithContracts3.V1.ServiceAccounts.Reply {
    public struct ApiKeysHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.Request.Create.Workspaces {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .uuidList(try JSON.Array(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList(try JSON.Array(LangSmithContracts3.V1.ServiceAccounts.Request.Create.Workspaces.ObjectList.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .uuidList(let value): try JSON.Array(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder).json(value)
                case .objectList(let value): try JSON.Array(LangSmithContracts3.V1.ServiceAccounts.Request.Create.Workspaces.ObjectList.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.Request.Create.Workspaces {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
            self.roleId = roleId
        }
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.Request.Create {
    public enum Workspaces: Hashable, Sendable, JSON.Coded {
        indirect case uuidList([Coder::Coder.Text<IETF.RFC.`9562`.UUID>])
        indirect case objectList([LangSmithContracts3.V1.ServiceAccounts.Request.Create.Workspaces.ObjectList])
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.ServiceAccounts.Reply.ApiKeysHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts3.V1.ServiceAccounts.Reply.ApiKeysHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
