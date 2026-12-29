public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts4.V1.Fleet.Secrets.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.SecretsListResponse
            func create(_ request: [LangSmith.SecretsBulkUpsertItem]) async throws(LangSmith.Failure)
            func replace(name: String, _ request: LangSmithContracts4.V1.Fleet.Secrets.Request.Replace) async throws(LangSmith.Failure)
            func delete(name: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Secrets: HTTP.Interface {}

extension LangSmithContracts4.V1.Fleet.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fleet/secrets"
        HTTP.Query.form(LangSmithContracts4.V1.Fleet.Secrets.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Fleet.Secrets.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fleet/secrets"
        HTTP.Body.json([LangSmith.SecretsBulkUpsertItem].self)
    }
}

extension LangSmithContracts4.V1.Fleet.Secrets.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/fleet/secrets"
        \.name
        HTTP.Body.json(LangSmithContracts4.V1.Fleet.Secrets.Request.Replace.self)
    }
}

extension LangSmithContracts4.V1.Fleet.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/fleet/secrets"
        \.name
    }
}

extension LangSmithContracts4.V1.Fleet.Secrets {
    public enum Request {}
}

extension LangSmithContracts4.V1.Fleet.Secrets.Request {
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

extension LangSmithContracts4.V1.Fleet.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}
