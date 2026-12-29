public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantUsageLimitInfo: Hashable, Sendable, JSON.Coded {
        public var inRejectSet: Bool
        public var usageLimitType: LangSmith.TenantUsageLimitInfo.UsageLimitType?
        public var tenantLimit: Int64?

        public init(inRejectSet: Bool, usageLimitType: LangSmith.TenantUsageLimitInfo.UsageLimitType? = nil, tenantLimit: Int64? = nil) {
            self.inRejectSet = inRejectSet
            self.usageLimitType = usageLimitType
            self.tenantLimit = tenantLimit
        }
    }
}

extension LangSmith.TenantUsageLimitInfo.UsageLimitType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payload_size": .payloadSize
            case "events_ingested_per_hour": .eventsIngestedPerHour
            case "total_unique_traces": .totalUniqueTraces
            case "events_ingested_per_minute": .eventsIngestedPerMinute
            case "traces_deleted_per_hour": .tracesDeletedPerHour
            case "user_defined_monthly_traces": .userDefinedMonthlyTraces
            case "user_defined_monthly_longlived_traces": .userDefinedMonthlyLonglivedTraces
            case "user_defined_unknown": .userDefinedUnknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payloadSize: "payload_size"
        case .eventsIngestedPerHour: "events_ingested_per_hour"
        case .totalUniqueTraces: "total_unique_traces"
        case .eventsIngestedPerMinute: "events_ingested_per_minute"
        case .tracesDeletedPerHour: "traces_deleted_per_hour"
        case .userDefinedMonthlyTraces: "user_defined_monthly_traces"
        case .userDefinedMonthlyLonglivedTraces: "user_defined_monthly_longlived_traces"
        case .userDefinedUnknown: "user_defined_unknown"
        case .other(let value): value
        }
    }
}

extension LangSmith.TenantUsageLimitInfo {
    public enum UsageLimitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payloadSize
        case eventsIngestedPerHour
        case totalUniqueTraces
        case eventsIngestedPerMinute
        case tracesDeletedPerHour
        case userDefinedMonthlyTraces
        case userDefinedMonthlyLonglivedTraces
        case userDefinedUnknown
        case other(String)
    }
}
