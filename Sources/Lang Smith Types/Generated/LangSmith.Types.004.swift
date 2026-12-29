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
    public struct TracerSession: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var extra: JSON?
        public var name: String?
        public var description: String?
        public var defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var traceTier: LangSmith.TracerSession.TraceTier?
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
        public var feedbackStats: JSON?
        public var sessionFeedbackStats: JSON?
        public var runFacets: [JSON]?
        public var errorRate: Double?
        public var streamingRate: Double?
        public var testRunNumber: Int64?
        public var experimentProgress: LangSmith.ExperimentProgress?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            extra: JSON? = nil,
            name: String? = nil,
            description: String? = nil,
            defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            traceTier: LangSmith.TracerSession.TraceTier? = nil,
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
            feedbackStats: JSON? = nil,
            sessionFeedbackStats: JSON? = nil,
            runFacets: [JSON]? = nil,
            errorRate: Double? = nil,
            streamingRate: Double? = nil,
            testRunNumber: Int64? = nil,
            experimentProgress: LangSmith.ExperimentProgress? = nil
        ) {
            self.id = id
            self.tenantId = tenantId
            self.startTime = startTime
            self.endTime = endTime
            self.extra = extra
            self.name = name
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

extension LangSmith.TracerSession.TraceTier {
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

extension LangSmith.TracerSession {
    public enum TraceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longlived
        case shortlived
        case other(String)
    }
}
