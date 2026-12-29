public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Lang_Smith_Types

extension LangSmithContracts2.V1.Runs.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var v2: LangSmithContracts2.V1.Runs.Rules.Logs.V2 { get }
            func list(ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Runs.Rules.Logs.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.RuleLog]
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Logs: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Rules.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/runs/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "logs"
        HTTP.Query.form(LangSmithContracts2.V1.Runs.Rules.Logs.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Logs {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Rules.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.startTime = startTime
            self.endTime = endTime
            self.sessionId = sessionId
        }
    }
}
