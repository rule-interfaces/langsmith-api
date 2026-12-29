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
    public struct RunComparisonView: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var runType: LangSmith.RunComparisonView.RunType
        public var traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: String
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
        public var dottedOrder: String?
        public var traceMinStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var traceMaxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var referenceExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var totalTokens: Int64?
        public var promptTokens: Int64?
        public var completionTokens: Int64?
        public var firstTokenTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var totalCost: String?
        public var promptCost: String?
        public var completionCost: String?
        public var feedbackStats: [String: JSON]?
        public var appPath: String?

        public init(
            name: String,
            runType: LangSmith.RunComparisonView.RunType,
            traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: String,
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
            dottedOrder: String? = nil,
            traceMinStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            traceMaxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            referenceExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            totalTokens: Int64? = nil,
            promptTokens: Int64? = nil,
            completionTokens: Int64? = nil,
            firstTokenTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totalCost: String? = nil,
            promptCost: String? = nil,
            completionCost: String? = nil,
            feedbackStats: [String: JSON]? = nil,
            appPath: String? = nil
        ) {
            self.name = name
            self.runType = runType
            self.traceId = traceId
            self.id = id
            self.sessionId = sessionId
            self.status = status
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
            self.dottedOrder = dottedOrder
            self.traceMinStartTime = traceMinStartTime
            self.traceMaxStartTime = traceMaxStartTime
            self.referenceExampleId = referenceExampleId
            self.totalTokens = totalTokens
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.firstTokenTime = firstTokenTime
            self.totalCost = totalCost
            self.promptCost = promptCost
            self.completionCost = completionCost
            self.feedbackStats = feedbackStats
            self.appPath = appPath
        }
    }
}

extension LangSmith.RunComparisonView.RunType {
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

extension LangSmith.RunComparisonView {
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
