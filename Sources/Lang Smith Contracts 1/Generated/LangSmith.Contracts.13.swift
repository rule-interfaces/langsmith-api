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

extension LangSmithContracts1.V1.Workspaces.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts1.V1.Workspaces.Current.Stats.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.TenantStats
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Stats: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/stats"
        HTTP.Query.form(LangSmithContracts1.V1.Workspaces.Current.Stats.Request.GetQuery.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.Stats {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Current.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.tagValueId = tagValueId
        }
    }
}
