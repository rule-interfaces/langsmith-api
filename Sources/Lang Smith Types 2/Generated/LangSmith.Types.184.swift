public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunsanalyticsProjectUser: Hashable, Sendable, JSON.Coded {
        public var lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var statsStatus: LangSmith.RunsanalyticsProjectUser.StatsStatus
        public var userId: String
        public var errorCount: Int64?
        public var errorRate: Double?
        public var latencyP50Seconds: Double?
        public var latencyP99Seconds: Double?
        public var totalCost: Double?
        public var totalTokens: Int64?
        public var traceCount: Int64?

        public init(
            lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            statsStatus: LangSmith.RunsanalyticsProjectUser.StatsStatus,
            userId: String,
            errorCount: Int64? = nil,
            errorRate: Double? = nil,
            latencyP50Seconds: Double? = nil,
            latencyP99Seconds: Double? = nil,
            totalCost: Double? = nil,
            totalTokens: Int64? = nil,
            traceCount: Int64? = nil
        ) {
            self.lastSeen = lastSeen
            self.statsStatus = statsStatus
            self.userId = userId
            self.errorCount = errorCount
            self.errorRate = errorRate
            self.latencyP50Seconds = latencyP50Seconds
            self.latencyP99Seconds = latencyP99Seconds
            self.totalCost = totalCost
            self.totalTokens = totalTokens
            self.traceCount = traceCount
        }
    }
}

extension LangSmith.RunsanalyticsProjectUser.StatsStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "ready": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .ready: "ready"
        case .other(let value): value
        }
    }
}

extension LangSmith.RunsanalyticsProjectUser {
    public enum StatsStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case ready
        case other(String)
    }
}
