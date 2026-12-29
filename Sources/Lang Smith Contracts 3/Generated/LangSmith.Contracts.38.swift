public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.UsageLimits.Org {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> LangSmith.OrgDefaultMonthlyTraceLimit
            func replace(_ request: LangSmithContracts3.V1.UsageLimits.Org.Default.Request.Replace) async throws(LangSmith.Failure) -> LangSmith.OrgDefaultMonthlyTraceLimit
            func delete() async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts3.V1.UsageLimits.Org.Default: HTTP.Interface {}

extension LangSmithContracts3.V1.UsageLimits.Org.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/usage-limits/org/default"
    }
}

extension LangSmithContracts3.V1.UsageLimits.Org.Default.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/usage-limits/org/default"
        HTTP.Body.json(LangSmithContracts3.V1.UsageLimits.Org.Default.Request.Replace.self)
    }
}

extension LangSmithContracts3.V1.UsageLimits.Org.Default.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/usage-limits/org/default"
    }
}

extension LangSmithContracts3.V1.UsageLimits.Org.Default {
    public enum Request {}
}

extension LangSmithContracts3.V1.UsageLimits.Org.Default.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var limitValue: Int64
        public var applyTo: String?
        public var alertThresholds: [LangSmith.AlertThreshold]?

        public init(limitValue: Int64, applyTo: String? = nil, alertThresholds: [LangSmith.AlertThreshold]? = nil) {
            self.limitValue = limitValue
            self.applyTo = applyTo
            self.alertThresholds = alertThresholds
        }
    }
}
