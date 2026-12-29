public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plan: Plan.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts1.V1.Orgs.Current.Plan.Request.Create) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Plan: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Plan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/plan"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.Plan.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Plan {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.Plan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tier: LangSmithContracts1.V1.Orgs.Current.Plan.Request.Create.Tier
        public var displayName: String?

        public init(tier: LangSmithContracts1.V1.Orgs.Current.Plan.Request.Create.Tier, displayName: String? = nil) {
            self.tier = tier
            self.displayName = displayName
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Plan.Request.Create.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "developer": .developer
            case "developer_01_2026": .developer012026
            case "developer_07_2026": .developer072026
            case "developer_10_2026": .developer102026
            case "plus": .plus
            case "plus_01_2026": .plus012026
            case "plus_07_2026": .plus072026
            case "plus_10_2026": .plus102026
            case "plus_11_2026": .plus112026
            case "startup": .startup
            case "startup_v0": .startupV0
            case "startup_07_2026": .startup072026
            case "startup_10_2026": .startup102026
            case "partner": .partner
            case "premier": .premier
            case "free": .free
            case "free_07_2026": .free072026
            case "free_10_2026": .free102026
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .developer: "developer"
        case .developer012026: "developer_01_2026"
        case .developer072026: "developer_07_2026"
        case .developer102026: "developer_10_2026"
        case .plus: "plus"
        case .plus012026: "plus_01_2026"
        case .plus072026: "plus_07_2026"
        case .plus102026: "plus_10_2026"
        case .plus112026: "plus_11_2026"
        case .startup: "startup"
        case .startupV0: "startup_v0"
        case .startup072026: "startup_07_2026"
        case .startup102026: "startup_10_2026"
        case .partner: "partner"
        case .premier: "premier"
        case .free: "free"
        case .free072026: "free_07_2026"
        case .free102026: "free_10_2026"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Plan.Request.Create {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case developer
        case developer012026
        case developer072026
        case developer102026
        case plus
        case plus012026
        case plus072026
        case plus102026
        case plus112026
        case startup
        case startupV0
        case startup072026
        case startup102026
        case partner
        case premier
        case free
        case free072026
        case free102026
        case other(String)
    }
}
