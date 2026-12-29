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
    public struct TTLSettings: Hashable, Sendable, JSON.Coded {
        public var defaultTraceTier: LangSmith.TTLSettings.DefaultTraceTier
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var configuredBy: LangSmith.TTLSettings.ConfiguredBy
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var applyToAllProjects: Bool?
        public var longlivedTtlDays: Int64?

        public init(
            defaultTraceTier: LangSmith.TTLSettings.DefaultTraceTier,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            configuredBy: LangSmith.TTLSettings.ConfiguredBy,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            applyToAllProjects: Bool? = nil,
            longlivedTtlDays: Int64? = nil
        ) {
            self.defaultTraceTier = defaultTraceTier
            self.id = id
            self.organizationId = organizationId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.configuredBy = configuredBy
            self.tenantId = tenantId
            self.applyToAllProjects = applyToAllProjects
            self.longlivedTtlDays = longlivedTtlDays
        }
    }
}

extension LangSmith.TTLSettings.DefaultTraceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "longlived": .longlived
            case "shortlived": .shortlived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .longlived: "longlived"
        case .shortlived: "shortlived"
        case .other(let value): value
        }
    }
}

extension LangSmith.TTLSettings.ConfiguredBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension LangSmith.TTLSettings {
    public enum DefaultTraceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longlived
        case shortlived
        case other(String)
    }
}

extension LangSmith.TTLSettings {
    public enum ConfiguredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case other(String)
    }
}
