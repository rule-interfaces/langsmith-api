public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerVisiblePlanInfo: Hashable, Sendable, JSON.Coded {
        public var tier: LangSmith.CustomerVisiblePlanInfo.Tier
        public var startedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endsOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(tier: LangSmith.CustomerVisiblePlanInfo.Tier, startedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endsOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.tier = tier
            self.startedOn = startedOn
            self.endsOn = endsOn
        }
    }
}

extension LangSmith.CustomerVisiblePlanInfo.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_plan": .noPlan
            case "developer": .developer
            case "developer_01_2026": .developer012026
            case "developer_07_2026": .developer072026
            case "developer_10_2026": .developer102026
            case "plus": .plus
            case "plus_01_2026": .plus012026
            case "plus_07_2026": .plus072026
            case "plus_10_2026": .plus102026
            case "plus_11_2026": .plus112026
            case "enterprise": .enterprise
            case "developer_legacy": .developerLegacy
            case "plus_legacy": .plusLegacy
            case "free": .free
            case "free_07_2026": .free072026
            case "free_10_2026": .free102026
            case "enterprise_legacy": .enterpriseLegacy
            case "startup": .startup
            case "startup_v0": .startupV0
            case "startup_07_2026": .startup072026
            case "startup_10_2026": .startup102026
            case "partner": .partner
            case "premier": .premier
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noPlan: "no_plan"
        case .developer: "developer"
        case .developer012026: "developer_01_2026"
        case .developer072026: "developer_07_2026"
        case .developer102026: "developer_10_2026"
        case .plus: "plus"
        case .plus012026: "plus_01_2026"
        case .plus072026: "plus_07_2026"
        case .plus102026: "plus_10_2026"
        case .plus112026: "plus_11_2026"
        case .enterprise: "enterprise"
        case .developerLegacy: "developer_legacy"
        case .plusLegacy: "plus_legacy"
        case .free: "free"
        case .free072026: "free_07_2026"
        case .free102026: "free_10_2026"
        case .enterpriseLegacy: "enterprise_legacy"
        case .startup: "startup"
        case .startupV0: "startup_v0"
        case .startup072026: "startup_07_2026"
        case .startup102026: "startup_10_2026"
        case .partner: "partner"
        case .premier: "premier"
        case .other(let value): value
        }
    }
}

extension LangSmith.CustomerVisiblePlanInfo {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noPlan
        case developer
        case developer012026
        case developer072026
        case developer102026
        case plus
        case plus012026
        case plus072026
        case plus102026
        case plus112026
        case enterprise
        case developerLegacy
        case plusLegacy
        case free
        case free072026
        case free102026
        case enterpriseLegacy
        case startup
        case startupV0
        case startup072026
        case startup102026
        case partner
        case premier
        case other(String)
    }
}
