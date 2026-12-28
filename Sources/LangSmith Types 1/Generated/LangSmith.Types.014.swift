public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelPriceMap: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var matchPattern: String
        public var promptCost: String
        public var completionCost: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scope: LangSmith.ModelPriceMap.Scope?
        public var matchPath: [String]?
        public var modelConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var promptCostDetails: [String: String]?
        public var completionCostDetails: [String: String]?
        public var provider: String?
        public var promptTokensAbove: Int64?

        public init(
            name: String,
            matchPattern: String,
            promptCost: String,
            completionCost: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scope: LangSmith.ModelPriceMap.Scope? = nil,
            matchPath: [String]? = nil,
            modelConfigId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            promptCostDetails: [String: String]? = nil,
            completionCostDetails: [String: String]? = nil,
            provider: String? = nil,
            promptTokensAbove: Int64? = nil
        ) {
            self.name = name
            self.matchPattern = matchPattern
            self.promptCost = promptCost
            self.completionCost = completionCost
            self.id = id
            self.startTime = startTime
            self.tenantId = tenantId
            self.organizationId = organizationId
            self.scope = scope
            self.matchPath = matchPath
            self.modelConfigId = modelConfigId
            self.promptCostDetails = promptCostDetails
            self.completionCostDetails = completionCostDetails
            self.provider = provider
            self.promptTokensAbove = promptTokensAbove
        }
    }
}

extension LangSmith.ModelPriceMap.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUILTIN": .builtin
            case "ORGANIZATION": .organization
            case "WORKSPACE": .workspace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .builtin: "BUILTIN"
        case .organization: "ORGANIZATION"
        case .workspace: "WORKSPACE"
        case .other(let value): value
        }
    }
}

extension LangSmith.ModelPriceMap {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case builtin
        case organization
        case workspace
        case other(String)
    }
}
