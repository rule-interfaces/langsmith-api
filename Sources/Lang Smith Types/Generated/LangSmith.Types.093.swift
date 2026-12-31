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
    public struct QueryRunResponse: Hashable, Sendable, JSON.Coded {
        public var appPath: String?
        public var attachments: [String: String]?
        public var completionCost: Double?
        public var completionCostDetails: LangSmith.QueryRunCompletionCostDetails?
        public var completionTokenDetails: LangSmith.QueryRunCompletionTokenDetails?
        public var completionTokens: Int64?
        public var dottedOrder: String?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: String?
        public var errorPreview: String?
        public var events: [LangSmith.QueryRunEvent]?
        public var extra: JSON?
        public var feedbackStats: [String: LangSmith.QueryRunFeedbackStat]?
        public var firstTokenTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var inputs: JSON?
        public var inputsPreview: String?
        public var insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isInDataset: Bool?
        public var isRoot: Bool?
        public var lastQueuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var latencySeconds: Double?
        public var lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var manifest: JSON?
        public var metadata: JSON?
        public var name: String?
        public var outputs: JSON?
        public var outputsPreview: String?
        public var parentRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var priceModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var promptCost: Double?
        public var promptCostDetails: LangSmith.QueryRunPromptCostDetails?
        public var promptTokenDetails: LangSmith.QueryRunPromptTokenDetails?
        public var promptTokens: Int64?
        public var queryMetadata: JSON?
        public var referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var referenceExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var runType: LangSmith.QueryRunResponse.RunType?
        public var shareUrl: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: LangSmith.QueryRunResponse.Status?
        public var tags: [String]?
        public var threadEvaluationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var totalCost: Double?
        public var totalTokens: Int64?
        public var traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        @inline(never)
        public init(
            appPath: String? = nil,
            attachments: [String: String]? = nil,
            completionCost: Double? = nil,
            completionCostDetails: LangSmith.QueryRunCompletionCostDetails? = nil,
            completionTokenDetails: LangSmith.QueryRunCompletionTokenDetails? = nil,
            completionTokens: Int64? = nil,
            dottedOrder: String? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: String? = nil,
            errorPreview: String? = nil,
            events: [LangSmith.QueryRunEvent]? = nil,
            extra: JSON? = nil,
            feedbackStats: [String: LangSmith.QueryRunFeedbackStat]? = nil,
            firstTokenTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            inputs: JSON? = nil,
            inputsPreview: String? = nil,
            insertedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isInDataset: Bool? = nil,
            isRoot: Bool? = nil,
            lastQueuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latencySeconds: Double? = nil,
            lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            manifest: JSON? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            outputs: JSON? = nil,
            outputsPreview: String? = nil,
            parentRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            priceModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            promptCost: Double? = nil,
            promptCostDetails: LangSmith.QueryRunPromptCostDetails? = nil,
            promptTokenDetails: LangSmith.QueryRunPromptTokenDetails? = nil,
            promptTokens: Int64? = nil,
            queryMetadata: JSON? = nil,
            referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            referenceExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            runType: LangSmith.QueryRunResponse.RunType? = nil,
            shareUrl: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: LangSmith.QueryRunResponse.Status? = nil,
            tags: [String]? = nil,
            threadEvaluationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            totalCost: Double? = nil,
            totalTokens: Int64? = nil,
            traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.appPath = appPath
            self.attachments = attachments
            self.completionCost = completionCost
            self.completionCostDetails = completionCostDetails
            self.completionTokenDetails = completionTokenDetails
            self.completionTokens = completionTokens
            self.dottedOrder = dottedOrder
            self.endTime = endTime
            self.error = error
            self.errorPreview = errorPreview
            self.events = events
            self.extra = extra
            self.feedbackStats = feedbackStats
            self.firstTokenTime = firstTokenTime
            self.id = id
            self.inputs = inputs
            self.inputsPreview = inputsPreview
            self.insertedAt = insertedAt
            self.isInDataset = isInDataset
            self.isRoot = isRoot
            self.lastQueuedAt = lastQueuedAt
            self.latencySeconds = latencySeconds
            self.lsUserId = lsUserId
            self.manifest = manifest
            self.metadata = metadata
            self.name = name
            self.outputs = outputs
            self.outputsPreview = outputsPreview
            self.parentRunIds = parentRunIds
            self.priceModelId = priceModelId
            self.projectId = projectId
            self.promptCost = promptCost
            self.promptCostDetails = promptCostDetails
            self.promptTokenDetails = promptTokenDetails
            self.promptTokens = promptTokens
            self.queryMetadata = queryMetadata
            self.referenceDatasetId = referenceDatasetId
            self.referenceExampleId = referenceExampleId
            self.runType = runType
            self.shareUrl = shareUrl
            self.startTime = startTime
            self.status = status
            self.tags = tags
            self.threadEvaluationTime = threadEvaluationTime
            self.threadId = threadId
            self.totalCost = totalCost
            self.totalTokens = totalTokens
            self.traceId = traceId
        }
    }
}

extension LangSmith.QueryRunResponse.RunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOOL": .tool
            case "CHAIN": .chain
            case "LLM": .llm
            case "RETRIEVER": .retriever
            case "EMBEDDING": .embedding
            case "PROMPT": .prompt
            case "PARSER": .parser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tool: "TOOL"
        case .chain: "CHAIN"
        case .llm: "LLM"
        case .retriever: "RETRIEVER"
        case .embedding: "EMBEDDING"
        case .prompt: "PROMPT"
        case .parser: "PARSER"
        case .other(let value): value
        }
    }
}

extension LangSmith.QueryRunResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "ERROR": .error
            case "PENDING": .pending
            case "INTERRUPTED": .interrupted
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .error: "ERROR"
        case .pending: "PENDING"
        case .interrupted: "INTERRUPTED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension LangSmith.QueryRunResponse {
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

extension LangSmith.QueryRunResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case pending
        case interrupted
        case cancelled
        case other(String)
    }
}
