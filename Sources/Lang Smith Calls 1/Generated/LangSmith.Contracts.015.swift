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

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PlaygroundSettings: PlaygroundSettings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts.API.V2.PlaygroundSettings.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.ListPlaygroundSettingsResponse
        }
    }
}

extension LangSmithContracts.API.V2.PlaygroundSettings: HTTP.Interface {}

extension LangSmithContracts.API.V2.PlaygroundSettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/playground-settings"
        HTTP.Query.form(LangSmithContracts.API.V2.PlaygroundSettings.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.PlaygroundSettings {
    public enum Request {}
}

extension LangSmithContracts.API.V2.PlaygroundSettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var scope: LangSmithContracts.API.V2.PlaygroundSettings.Request.ListQuery.Scope?
        public var pageSize: Int64?
        public var cursor: String?

        public init(scope: LangSmithContracts.API.V2.PlaygroundSettings.Request.ListQuery.Scope? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.scope = scope
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension LangSmithContracts.API.V2.PlaygroundSettings.Request.ListQuery.Scope {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.PlaygroundSettings.Request.ListQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case workspace
        case organization
    }
}
