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

extension LangSmithContracts2.V1.Runs.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LastApplied: LastApplied.Interface, Sendable {
        public protocol Interface {
            func get(ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Runs.Rules.LastApplied.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.RuleLog
        }
    }
}

extension LangSmithContracts2.V1.Runs.Rules.LastApplied: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Rules.LastApplied.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/runs/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "last_applied"
        HTTP.Query.form(LangSmithContracts2.V1.Runs.Rules.LastApplied.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Runs.Rules.LastApplied {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Rules.LastApplied.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var backfill: Bool?

        public init(backfill: Bool? = nil) {
            self.backfill = backfill
        }
    }
}
