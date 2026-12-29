public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageLimit: Hashable, Sendable, JSON.Coded {
        public var limitType: LangSmith.UsageLimit.LimitType
        public var limitValue: Int64
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scope: LangSmith.UsageLimit.Scope?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isInheritedFromOrgDefault: Bool?

        public init(
            limitType: LangSmith.UsageLimit.LimitType,
            limitValue: Int64,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scope: LangSmith.UsageLimit.Scope? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isInheritedFromOrgDefault: Bool? = nil
        ) {
            self.limitType = limitType
            self.limitValue = limitValue
            self.tenantId = tenantId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.id = id
            self.scope = scope
            self.sessionId = sessionId
            self.identityId = identityId
            self.isInheritedFromOrgDefault = isInheritedFromOrgDefault
        }
    }
}

extension LangSmith.UsageLimit.LimitType {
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

extension LangSmith.UsageLimit.Scope {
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

extension LangSmith.UsageLimit {
    public enum LimitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthlyTraces
        case monthlyLonglivedTraces
        case other(String)
    }
}

extension LangSmith.UsageLimit {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspace
        case project
        case user
        case other(String)
    }
}
