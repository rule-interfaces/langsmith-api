public import Coder
import Form_IETF_RFC_4122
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
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Sessions.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rename: Rename.Interface, Sendable {
        public protocol Interface {
            func update(
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Sessions.Views.Rename.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.FilterView
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Rename: HTTP.Interface {}

extension LangSmithContracts1.V1.Sessions.Views.Rename.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "views"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "rename"
        HTTP.Body.json(LangSmithContracts1.V1.Sessions.Views.Rename.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Views.Rename {
    public enum Request {}
}

extension LangSmithContracts1.V1.Sessions.Views.Rename.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var description: String?

        public init(displayName: String, description: String? = nil) {
            self.displayName = displayName
            self.description = description
        }
    }
}
