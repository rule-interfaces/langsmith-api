public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Workspaces.Current.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Encrypted: Encrypted.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.InternalSecretsResponse
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/secrets/encrypted"
        HTTP.Query.form(LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Request.GetQuery.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var service: LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Request.GetQuery.Service
        public var keyNames: [String]?
        public var expandIamRole: Bool?

        public init(service: LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Request.GetQuery.Service, keyNames: [String]? = nil, expandIamRole: Bool? = nil) {
            self.service = service
            self.keyNames = keyNames
            self.expandIamRole = expandIamRole
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Request.GetQuery.Service {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Request.GetQuery {
    public enum Service: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agentBuilder = "agent_builder"
        case polly
    }
}
