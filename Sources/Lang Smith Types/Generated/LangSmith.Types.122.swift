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
    public struct Session: Hashable, Sendable, JSON.Coded {
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: LangSmith.Session.TypeValue
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var extra: JSON?
        public var description: String?
        public var defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var traceTier: LangSmith.Session.TraceTier?
        public var longlivedTtlDays: Int64?
        public var runCount: Int64?
        public var latencyP50: Double?
        public var latencyP99: Double?
        public var firstTokenP50: Double?
        public var firstTokenP99: Double?
        public var totalTokens: Int64?
        public var promptTokens: Int64?
        public var completionTokens: Int64?
        public var totalCost: Double?
        public var promptCost: Double?
        public var completionCost: Double?
        public var lastRunStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastRunStartTimeLive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var feedbackStats: [String: LangSmith.SessionFeedbackStat]?
        public var sessionFeedbackStats: [String: LangSmith.SessionFeedbackStat]?
        public var runFacets: [JSON]?
        public var errorRate: Double?
        public var streamingRate: Double?
        public var testRunNumber: Int64?
        public var experimentProgress: LangSmith.ExperimentProgress?

        public init(
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: LangSmith.Session.TypeValue,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            extra: JSON? = nil,
            description: String? = nil,
            defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            traceTier: LangSmith.Session.TraceTier? = nil,
            longlivedTtlDays: Int64? = nil,
            runCount: Int64? = nil,
            latencyP50: Double? = nil,
            latencyP99: Double? = nil,
            firstTokenP50: Double? = nil,
            firstTokenP99: Double? = nil,
            totalTokens: Int64? = nil,
            promptTokens: Int64? = nil,
            completionTokens: Int64? = nil,
            totalCost: Double? = nil,
            promptCost: Double? = nil,
            completionCost: Double? = nil,
            lastRunStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastRunStartTimeLive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            feedbackStats: [String: LangSmith.SessionFeedbackStat]? = nil,
            sessionFeedbackStats: [String: LangSmith.SessionFeedbackStat]? = nil,
            runFacets: [JSON]? = nil,
            errorRate: Double? = nil,
            streamingRate: Double? = nil,
            testRunNumber: Int64? = nil,
            experimentProgress: LangSmith.ExperimentProgress? = nil
        ) {
            self.startTime = startTime
            self.name = name
            self.id = id
            self.tenantId = tenantId
            self.type = type
            self.endTime = endTime
            self.extra = extra
            self.description = description
            self.defaultDatasetId = defaultDatasetId
            self.referenceDatasetId = referenceDatasetId
            self.traceTier = traceTier
            self.longlivedTtlDays = longlivedTtlDays
            self.runCount = runCount
            self.latencyP50 = latencyP50
            self.latencyP99 = latencyP99
            self.firstTokenP50 = firstTokenP50
            self.firstTokenP99 = firstTokenP99
            self.totalTokens = totalTokens
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.totalCost = totalCost
            self.promptCost = promptCost
            self.completionCost = completionCost
            self.lastRunStartTime = lastRunStartTime
            self.lastRunStartTimeLive = lastRunStartTimeLive
            self.feedbackStats = feedbackStats
            self.sessionFeedbackStats = sessionFeedbackStats
            self.runFacets = runFacets
            self.errorRate = errorRate
            self.streamingRate = streamingRate
            self.testRunNumber = testRunNumber
            self.experimentProgress = experimentProgress
        }
    }
}

extension LangSmith.Session.TraceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LONG_LIVED": .longLived
            case "SHORT_LIVED": .shortLived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .longLived: "LONG_LIVED"
        case .shortLived: "SHORT_LIVED"
        case .other(let value): value
        }
    }
}

extension LangSmith.Session.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROJECT": .project
            case "AGENT": .agent
            case "EXPERIMENT": .experiment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .project: "PROJECT"
        case .agent: "AGENT"
        case .experiment: "EXPERIMENT"
        case .other(let value): value
        }
    }
}

extension LangSmith.Session {
    public enum TraceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longLived
        case shortLived
        case other(String)
    }
}

extension LangSmith.Session {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case agent
        case experiment
        case other(String)
    }
}
