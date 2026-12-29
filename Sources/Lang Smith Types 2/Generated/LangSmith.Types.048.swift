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
    public struct RunWithAnnotationQueueInfo: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var runType: LangSmith.RunWithAnnotationQueueInfo.RunType
        public var traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var dottedOrder: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: String
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var appPath: String
        public var queueRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var inputs: JSON?
        public var inputsPreview: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var extra: JSON?
        public var error: String?
        public var executionOrder: Int64?
        public var serialized: JSON?
        public var outputs: JSON?
        public var outputsPreview: String?
        public var parentRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var manifestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var manifestS3Id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var events: [JSON]?
        public var tags: [String]?
        public var inputsS3Urls: JSON?
        public var outputsS3Urls: JSON?
        public var s3Urls: JSON?
        public var traceMinStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var traceMaxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var childRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var directChildRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var parentRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var feedbackStats: [String: JSON]?
        public var referenceExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var totalTokens: Int64?
        public var promptTokens: Int64?
        public var completionTokens: Int64?
        public var promptTokenDetails: [String: Int64]?
        public var completionTokenDetails: [String: Int64]?
        public var totalCost: String?
        public var promptCost: String?
        public var completionCost: String?
        public var promptCostDetails: [String: String]?
        public var completionCostDetails: [String: String]?
        public var priceModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var firstTokenTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var messages: [JSON]?
        public var lastQueuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inDataset: Bool?
        public var shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var traceTier: LangSmith.RunWithAnnotationQueueInfo.TraceTier?
        public var traceFirstReceivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ttlSeconds: Int64?
        public var traceUpgrade: Bool?
        public var referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var threadId: String?
        public var lastReviewedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var effectiveAddedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reservedBy: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var completedBy: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var sourceProposedExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        @inline(never)
        public init(
            name: String,
            runType: LangSmith.RunWithAnnotationQueueInfo.RunType,
            traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            dottedOrder: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: String,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            appPath: String,
            queueRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            inputs: JSON? = nil,
            inputsPreview: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            extra: JSON? = nil,
            error: String? = nil,
            executionOrder: Int64? = nil,
            serialized: JSON? = nil,
            outputs: JSON? = nil,
            outputsPreview: String? = nil,
            parentRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            manifestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            manifestS3Id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            events: [JSON]? = nil,
            tags: [String]? = nil,
            inputsS3Urls: JSON? = nil,
            outputsS3Urls: JSON? = nil,
            s3Urls: JSON? = nil,
            traceMinStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            traceMaxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            childRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            directChildRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            parentRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            feedbackStats: [String: JSON]? = nil,
            referenceExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            totalTokens: Int64? = nil,
            promptTokens: Int64? = nil,
            completionTokens: Int64? = nil,
            promptTokenDetails: [String: Int64]? = nil,
            completionTokenDetails: [String: Int64]? = nil,
            totalCost: String? = nil,
            promptCost: String? = nil,
            completionCost: String? = nil,
            promptCostDetails: [String: String]? = nil,
            completionCostDetails: [String: String]? = nil,
            priceModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            firstTokenTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            messages: [JSON]? = nil,
            lastQueuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inDataset: Bool? = nil,
            shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            traceTier: LangSmith.RunWithAnnotationQueueInfo.TraceTier? = nil,
            traceFirstReceivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ttlSeconds: Int64? = nil,
            traceUpgrade: Bool? = nil,
            referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            threadId: String? = nil,
            lastReviewedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            effectiveAddedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reservedBy: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            completedBy: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            sourceProposedExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.name = name
            self.runType = runType
            self.traceId = traceId
            self.dottedOrder = dottedOrder
            self.id = id
            self.status = status
            self.sessionId = sessionId
            self.appPath = appPath
            self.queueRunId = queueRunId
            self.inputs = inputs
            self.inputsPreview = inputsPreview
            self.startTime = startTime
            self.endTime = endTime
            self.extra = extra
            self.error = error
            self.executionOrder = executionOrder
            self.serialized = serialized
            self.outputs = outputs
            self.outputsPreview = outputsPreview
            self.parentRunId = parentRunId
            self.manifestId = manifestId
            self.manifestS3Id = manifestS3Id
            self.events = events
            self.tags = tags
            self.inputsS3Urls = inputsS3Urls
            self.outputsS3Urls = outputsS3Urls
            self.s3Urls = s3Urls
            self.traceMinStartTime = traceMinStartTime
            self.traceMaxStartTime = traceMaxStartTime
            self.childRunIds = childRunIds
            self.directChildRunIds = directChildRunIds
            self.parentRunIds = parentRunIds
            self.feedbackStats = feedbackStats
            self.referenceExampleId = referenceExampleId
            self.totalTokens = totalTokens
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.promptTokenDetails = promptTokenDetails
            self.completionTokenDetails = completionTokenDetails
            self.totalCost = totalCost
            self.promptCost = promptCost
            self.completionCost = completionCost
            self.promptCostDetails = promptCostDetails
            self.completionCostDetails = completionCostDetails
            self.priceModelId = priceModelId
            self.firstTokenTime = firstTokenTime
            self.messages = messages
            self.lastQueuedAt = lastQueuedAt
            self.inDataset = inDataset
            self.shareToken = shareToken
            self.traceTier = traceTier
            self.traceFirstReceivedAt = traceFirstReceivedAt
            self.ttlSeconds = ttlSeconds
            self.traceUpgrade = traceUpgrade
            self.referenceDatasetId = referenceDatasetId
            self.threadId = threadId
            self.lastReviewedTime = lastReviewedTime
            self.addedAt = addedAt
            self.effectiveAddedAt = effectiveAddedAt
            self.reservedBy = reservedBy
            self.completedBy = completedBy
            self.sourceProposedExampleId = sourceProposedExampleId
        }
    }
}

extension LangSmith.RunWithAnnotationQueueInfo.RunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tool": .tool
            case "chain": .chain
            case "llm": .llm
            case "retriever": .retriever
            case "embedding": .embedding
            case "prompt": .prompt
            case "parser": .parser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tool: "tool"
        case .chain: "chain"
        case .llm: "llm"
        case .retriever: "retriever"
        case .embedding: "embedding"
        case .prompt: "prompt"
        case .parser: "parser"
        case .other(let value): value
        }
    }
}

extension LangSmith.RunWithAnnotationQueueInfo.TraceTier {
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

extension LangSmith.RunWithAnnotationQueueInfo {
    public enum RunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tool
        case chain
        case llm
        case retriever
        case embedding
        case prompt
        case parser
        case other(String)
    }
}

extension LangSmith.RunWithAnnotationQueueInfo {
    public enum TraceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longlived
        case shortlived
        case other(String)
    }
}
