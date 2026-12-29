public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Orgs.Current.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts1.V1.Orgs.Current.Billing.Usage.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.OrgUsage]
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.Usage: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Billing.Usage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/billing/usage"
        HTTP.Query.form(LangSmithContracts1.V1.Orgs.Current.Billing.Usage.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.Usage {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startingOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endingBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var onCurrentPlan: Bool?

        public init(startingOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endingBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, onCurrentPlan: Bool? = nil) {
            self.startingOn = startingOn
            self.endingBefore = endingBefore
            self.onCurrentPlan = onCurrentPlan
        }
    }
}
