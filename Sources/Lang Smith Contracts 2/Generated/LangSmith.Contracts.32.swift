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

extension LangSmithContracts2.V1.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            func get(threadId: String, _ query: LangSmithContracts2.V1.Runs.Threads.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.ThreadPreviewResponse
        }
    }
}

extension LangSmithContracts2.V1.Runs.Threads: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Threads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/runs/threads"
        \.threadId
        HTTP.Query.form(LangSmithContracts2.V1.Runs.Threads.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Runs.Threads {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var select: [LangSmithContracts2.V1.Runs.Threads.Request.GetQuery.Select]?
        public var variables: [String]?

        public init(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, select: [LangSmithContracts2.V1.Runs.Threads.Request.GetQuery.Select]? = nil, variables: [String]? = nil) {
            self.sessionId = sessionId
            self.select = select
            self.variables = variables
        }
    }
}

extension LangSmithContracts2.V1.Runs.Threads.Request.GetQuery.Select {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Runs.Threads.Request.GetQuery {
    public enum Select: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case allMessages = "all_messages"
        case humanAiPairs = "human_ai_pairs"
        case firstHumanLastAi = "first_human_last_ai"
    }
}
