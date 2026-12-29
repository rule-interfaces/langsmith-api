public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Handle: Handle.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts3.V1.Settings.Handle.Request.Create) async throws(LangSmith.Failure) -> LangSmith.TenantForUser
        }
    }
}

extension LangSmithContracts3.V1.Settings.Handle: HTTP.Interface {}

extension LangSmithContracts3.V1.Settings.Handle.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/settings/handle"
        HTTP.Body.json(LangSmithContracts3.V1.Settings.Handle.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.Settings.Handle {
    public enum Request {}
}

extension LangSmithContracts3.V1.Settings.Handle.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tenantHandle: String

        public init(tenantHandle: String) {
            self.tenantHandle = tenantHandle
        }
    }
}
