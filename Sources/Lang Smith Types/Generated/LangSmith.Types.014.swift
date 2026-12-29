public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationBillingInfo: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var config: LangSmith.OrganizationConfig
        public var connectedToStripe: Bool
        public var connectedToMetronome: Bool
        public var isPersonal: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tier: LangSmith.OrganizationBillingInfo.Tier?
        public var paymentMethod: LangSmith.StripePaymentMethodInfo?
        public var endOfBillingPeriod: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var currentPlan: LangSmith.CustomerVisiblePlanInfo?
        public var upcomingPlan: LangSmith.CustomerVisiblePlanInfo?
        public var reachedMaxWorkspaces: Bool?
        public var disabled: Bool?
        public var defaultSsoProvision: Bool?
        public var plusPlanTransition: LangSmith.PlusPlanTransitionInfo?

        @inline(never)
        public init(
            displayName: String,
            config: LangSmith.OrganizationConfig,
            connectedToStripe: Bool,
            connectedToMetronome: Bool,
            isPersonal: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tier: LangSmith.OrganizationBillingInfo.Tier? = nil,
            paymentMethod: LangSmith.StripePaymentMethodInfo? = nil,
            endOfBillingPeriod: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            currentPlan: LangSmith.CustomerVisiblePlanInfo? = nil,
            upcomingPlan: LangSmith.CustomerVisiblePlanInfo? = nil,
            reachedMaxWorkspaces: Bool? = nil,
            disabled: Bool? = nil,
            defaultSsoProvision: Bool? = nil,
            plusPlanTransition: LangSmith.PlusPlanTransitionInfo? = nil
        ) {
            self.displayName = displayName
            self.config = config
            self.connectedToStripe = connectedToStripe
            self.connectedToMetronome = connectedToMetronome
            self.isPersonal = isPersonal
            self.id = id
            self.tier = tier
            self.paymentMethod = paymentMethod
            self.endOfBillingPeriod = endOfBillingPeriod
            self.currentPlan = currentPlan
            self.upcomingPlan = upcomingPlan
            self.reachedMaxWorkspaces = reachedMaxWorkspaces
            self.disabled = disabled
            self.defaultSsoProvision = defaultSsoProvision
            self.plusPlanTransition = plusPlanTransition
        }
    }
}

extension LangSmith.OrganizationBillingInfo.Tier {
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

extension LangSmith.OrganizationBillingInfo {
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
