public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenants: Tenants.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts3.V1.Tenants.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.TenantForUser]
            func create(_ request: LangSmithContracts3.V1.Tenants.Request.Create) async throws(LangSmith.Failure) -> LangSmith.Tenant
        }
    }
}

extension LangSmithContracts3.V1.Tenants: HTTP.Interface {}

extension LangSmithContracts3.V1.Tenants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/tenants"
        HTTP.Query.form(LangSmithContracts3.V1.Tenants.Request.ListQuery.self)
    }
}

extension LangSmithContracts3.V1.Tenants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/tenants"
        HTTP.Body.json(LangSmithContracts3.V1.Tenants.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.Tenants {
    public enum Request {}
}

extension LangSmithContracts3.V1.Tenants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var skipCreate: Bool?
        public var includeDeleted: Bool?

        public init(skipCreate: Bool? = nil, includeDeleted: Bool? = nil) {
            self.skipCreate = skipCreate
            self.includeDeleted = includeDeleted
        }
    }
}

extension LangSmithContracts3.V1.Tenants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tenantHandle: String?
        public var isPersonal: Bool?

        public init(
            displayName: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tenantHandle: String? = nil,
            isPersonal: Bool? = nil
        ) {
            self.displayName = displayName
            self.id = id
            self.organizationId = organizationId
            self.tenantHandle = tenantHandle
            self.isPersonal = isPersonal
        }
    }
}
