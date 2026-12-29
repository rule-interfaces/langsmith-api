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
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            func list(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts.API.V2.Sessions.Views.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.ListFilterViewsResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Views: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sessions.Views.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "views"
        HTTP.Query.form(LangSmithContracts.API.V2.Sessions.Views.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Sessions.Views {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sessions.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: LangSmithContracts.API.V2.Sessions.Views.Request.ListQuery.TypeValue?
        public var pageSize: Int64?
        public var cursor: String?

        public init(type: LangSmithContracts.API.V2.Sessions.Views.Request.ListQuery.TypeValue? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.type = type
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension LangSmithContracts.API.V2.Sessions.Views.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Sessions.Views.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case runs
        case threads
        case singleRun = "single_run"
    }
}
