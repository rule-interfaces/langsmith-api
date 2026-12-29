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
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageLimits: UsageLimits.Interface, Sendable {
        public protocol Interface {
            var org: LangSmithContracts3.V1.UsageLimits.Org { get }
            func list() async throws(LangSmith.Failure) -> [LangSmith.UsageLimit]
            func replace(_ request: LangSmithContracts3.V1.UsageLimits.Request.Replace) async throws(LangSmith.Failure) -> LangSmith.UsageLimit
            func delete(usageLimitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.UsageLimits: HTTP.Interface {}

extension LangSmithContracts3.V1.UsageLimits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/usage-limits"
    }
}

extension LangSmithContracts3.V1.UsageLimits.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/usage-limits"
        HTTP.Body.json(LangSmithContracts3.V1.UsageLimits.Request.Replace.self)
    }
}

extension LangSmithContracts3.V1.UsageLimits.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/usage-limits"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.UsageLimits {
    public enum Request {}
}

extension LangSmithContracts3.V1.UsageLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var limitType: LangSmithContracts3.V1.UsageLimits.Request.Replace.LimitType
        public var limitValue: Int64
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scope: LangSmithContracts3.V1.UsageLimits.Request.Replace.Scope?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            limitType: LangSmithContracts3.V1.UsageLimits.Request.Replace.LimitType,
            limitValue: Int64,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scope: LangSmithContracts3.V1.UsageLimits.Request.Replace.Scope? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.limitType = limitType
            self.limitValue = limitValue
            self.id = id
            self.scope = scope
            self.sessionId = sessionId
            self.identityId = identityId
        }
    }
}

extension LangSmithContracts3.V1.UsageLimits.Request.Replace.LimitType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monthly_traces": .monthlyTraces
            case "monthly_longlived_traces": .monthlyLonglivedTraces
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthlyTraces: "monthly_traces"
        case .monthlyLonglivedTraces: "monthly_longlived_traces"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.UsageLimits.Request.Replace.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace": .workspace
            case "project": .project
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspace: "workspace"
        case .project: "project"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.UsageLimits.Request.Replace {
    public enum LimitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthlyTraces
        case monthlyLonglivedTraces
        case other(String)
    }
}

extension LangSmithContracts3.V1.UsageLimits.Request.Replace {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspace
        case project
        case user
        case other(String)
    }
}
