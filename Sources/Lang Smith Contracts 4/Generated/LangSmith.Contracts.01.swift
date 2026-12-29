public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts4.V1.Platform.Alerts.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.AlertsListAlertRulesResponse
            func create(sessionId: String, _ request: LangSmithContracts4.V1.Platform.Alerts.Request.Create) async throws(LangSmith.Failure) -> LangSmith.AlertsAlertRuleResponse
            func test(sessionId: String, _ request: LangSmithContracts4.V1.Platform.Alerts.Request.Test) async throws(LangSmith.Failure) -> [String: String]
            func get(sessionId: String, alertRuleId: String) async throws(LangSmith.Failure) -> LangSmith.AlertsAlertRuleResponse
            func update(
                sessionId: String,
                alertRuleId: String,
                _ request: LangSmithContracts4.V1.Platform.Alerts.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.AlertsUpdateAlertRuleResponse
            func delete(sessionId: String, alertRuleId: String) async throws(LangSmith.Failure) -> [String: String]
        }
    }
}

extension LangSmithContracts4.V1.Platform.Alerts: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Alerts.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/alerts"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Alerts.Request.GetQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Alerts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/alerts"
        \.sessionId
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Alerts.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.Alerts.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/alerts"
        \.sessionId
        "test"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Alerts.Request.Test.self)
    }
}

extension LangSmithContracts4.V1.Platform.Alerts.GetSessionId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/alerts"
        \.sessionId
        \.alertRuleId
    }
}

extension LangSmithContracts4.V1.Platform.Alerts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/alerts"
        \.sessionId
        \.alertRuleId
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Alerts.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Alerts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/alerts"
        \.sessionId
        \.alertRuleId
    }
}

extension LangSmithContracts4.V1.Platform.Alerts {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Alerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var actionTarget: [String]?
        public var cursor: String?
        public var hasSuspendedActions: Bool?
        public var limit: Int64?
        public var nameContains: String?
        public var offset: Int64?
        public var pageSize: Int64?
        public var sessionId: [String]?
        public var tagValueId: [String]?

        public init(
            actionTarget: [String]? = nil,
            cursor: String? = nil,
            hasSuspendedActions: Bool? = nil,
            limit: Int64? = nil,
            nameContains: String? = nil,
            offset: Int64? = nil,
            pageSize: Int64? = nil,
            sessionId: [String]? = nil,
            tagValueId: [String]? = nil
        ) {
            self.actionTarget = actionTarget
            self.cursor = cursor
            self.hasSuspendedActions = hasSuspendedActions
            self.limit = limit
            self.nameContains = nameContains
            self.offset = offset
            self.pageSize = pageSize
            self.sessionId = sessionId
            self.tagValueId = tagValueId
        }
    }
}

extension LangSmithContracts4.V1.Platform.Alerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actions: [LangSmith.AlertsAlertActionBase]
        public var rule: LangSmith.AlertsAlertRuleBase

        public init(actions: [LangSmith.AlertsAlertActionBase], rule: LangSmith.AlertsAlertRuleBase) {
            self.actions = actions
            self.rule = rule
        }
    }
}

extension LangSmithContracts4.V1.Platform.Alerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var actions: [LangSmith.AlertsAlertActionBase]
        public var rule: LangSmith.AlertsAlertRuleBase

        public init(actions: [LangSmith.AlertsAlertActionBase], rule: LangSmith.AlertsAlertRuleBase) {
            self.actions = actions
            self.rule = rule
        }
    }
}

extension LangSmithContracts4.V1.Platform.Alerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var actions: [LangSmith.AlertsAlertActionBase]?
        public var mutedUntil: String?
        public var rule: LangSmith.AlertsAlertRuleBase?
        public var status: LangSmithContracts4.V1.Platform.Alerts.Request.Update.Status?

        public init(
            actions: [LangSmith.AlertsAlertActionBase]? = nil,
            mutedUntil: String? = nil,
            rule: LangSmith.AlertsAlertRuleBase? = nil,
            status: LangSmithContracts4.V1.Platform.Alerts.Request.Update.Status? = nil
        ) {
            self.actions = actions
            self.mutedUntil = mutedUntil
            self.rule = rule
            self.status = status
        }
    }
}

extension LangSmithContracts4.V1.Platform.Alerts.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "muted": .muted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .muted: "muted"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts4.V1.Platform.Alerts.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case muted
        case other(String)
    }
}
