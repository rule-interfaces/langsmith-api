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
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Lang_Smith_Types

extension LangSmithContracts2.V1.Runs.Rules.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            func list(
                ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.Runs.Rules.Logs.V2.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.RuleLogsPaginatedResponse
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Logs.V2: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Rules.Logs.V2.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/runs/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "logs/v2"
        HTTP.Query.form(LangSmithContracts2.V1.Runs.Rules.Logs.V2.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.Logs.V2 {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Rules.Logs.V2.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var backfill: Bool?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            limit: Int64? = nil,
            cursor: String? = nil,
            backfill: Bool? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.limit = limit
            self.cursor = cursor
            self.backfill = backfill
            self.startTime = startTime
            self.endTime = endTime
            self.sessionId = sessionId
        }
    }
}
