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

extension LangSmithContracts.API.V2.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Share: Share.Interface, Sendable {
        public protocol Interface {
            func get(threadId: String, _ query: LangSmithContracts.API.V2.Threads.Share.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.ThreadshareShareTokenResponseBody
            func create(threadId: String, _ request: LangSmithContracts.API.V2.Threads.Share.Request.Create) async throws(LangSmith.Failure) -> LangSmith.ThreadshareShareTokenResponseBody
            func delete(threadId: String, _ query: LangSmithContracts.API.V2.Threads.Share.Request.DeleteQuery) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts.API.V2.Threads.Share: HTTP.Interface {}

extension LangSmithContracts.API.V2.Threads.Share.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/threads"
        \.threadId
        "share"
        HTTP.Query.form(LangSmithContracts.API.V2.Threads.Share.Request.GetQuery.self)
    }
}

extension LangSmithContracts.API.V2.Threads.Share.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/threads"
        \.threadId
        "share"
        HTTP.Body.json(LangSmithContracts.API.V2.Threads.Share.Request.Create.self)
    }
}

extension LangSmithContracts.API.V2.Threads.Share.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/threads"
        \.threadId
        "share"
        HTTP.Query.form(LangSmithContracts.API.V2.Threads.Share.Request.DeleteQuery.self)
    }
}

extension LangSmithContracts.API.V2.Threads.Share {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Threads.Share.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.projectId = projectId
        }
    }
}

extension LangSmithContracts.API.V2.Threads.Share.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.projectId = projectId
        }
    }
}

extension LangSmithContracts.API.V2.Threads.Share.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.projectId = projectId
        }
    }
}
