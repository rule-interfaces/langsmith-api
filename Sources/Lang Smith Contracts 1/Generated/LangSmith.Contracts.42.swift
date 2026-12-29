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

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboard: Dashboard.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.OrganizationDashboard
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Dashboard: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Dashboard.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/dashboard"
        HTTP.Query.form(LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Dashboard {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.Dashboard.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var type: LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery.TypeValue
        public var colorScheme: LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery.ColorScheme?

        public init(type: LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery.TypeValue, colorScheme: LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery.ColorScheme? = nil) {
            self.type = type
            self.colorScheme = colorScheme
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery.ColorScheme {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoices
        case usage
        case credits
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Dashboard.Request.GetQuery {
    public enum ColorScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case light
        case dark
    }
}
