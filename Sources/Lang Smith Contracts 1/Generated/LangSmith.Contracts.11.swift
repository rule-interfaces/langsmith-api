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

extension LangSmithContracts1.V1.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resolutions: Resolutions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.AddressesResolveResponse
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Resolutions: HTTP.Interface {}

extension LangSmithContracts1.V1.Sessions.Resolutions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions/resolutions"
        HTTP.Query.form(LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Resolutions {
    public enum Request {}
}

extension LangSmithContracts1.V1.Sessions.Resolutions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var kind: LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery.Kind
        public var id: String?
        public var environment: LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery.Environment?

        public init(
            kind: LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery.Kind,
            id: String? = nil,
            environment: LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery.Environment? = nil
        ) {
            self.kind = kind
            self.id = id
            self.environment = environment
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery.Kind {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery.Environment {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agent = "AGENT"
        case experiment = "EXPERIMENT"
        case evaluator = "EVALUATOR"
    }
}

extension LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery {
    public enum Environment: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case local = "LOCAL"
        case development = "DEVELOPMENT"
        case staging = "STAGING"
        case production = "PRODUCTION"
    }
}
