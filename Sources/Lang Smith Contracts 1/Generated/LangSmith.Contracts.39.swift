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

extension LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/billing/granular-usage/export"
        HTTP.Query.form(LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var groupBy: LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.GroupBy?
        public var kind: LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.Kind?
        public var traceTier: LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.TraceTier?

        public init(
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            groupBy: LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.GroupBy? = nil,
            kind: LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.Kind? = nil,
            traceTier: LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.TraceTier? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.workspaceIds = workspaceIds
            self.groupBy = groupBy
            self.kind = kind
            self.traceTier = traceTier
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.GroupBy {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.Kind {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery.TraceTier {
    public var description: String { rawValue }
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case apiKey = "api_key"
        case project
        case workspace
        case traceTier = "trace_tier"
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case traces
        case langsmithDeployments = "langsmith_deployments"
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Request.GetQuery {
    public enum TraceTier: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case longlived
        case shortlived
    }
}
