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
    public struct ThreadsThreadTraceListItem: Hashable, Sendable, JSON.Coded {
        public var completionCost: Double?
        public var completionCostDetails: LangSmith.QueryRunCompletionCostDetails?
        public var completionTokenDetails: LangSmith.QueryRunCompletionTokenDetails?
        public var completionTokens: Int64?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: String?
        public var errorPreview: String?
        public var firstTokenTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inputs: JSON?
        public var inputsPreview: String?
        public var latency: Double?
        public var name: String?
        public var op: Double?
        public var outputs: JSON?
        public var outputsPreview: String?
        public var promptCost: Double?
        public var promptCostDetails: LangSmith.QueryRunPromptCostDetails?
        public var promptTokenDetails: LangSmith.QueryRunPromptTokenDetails?
        public var promptTokens: Int64?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var totalCost: Double?
        public var totalTokens: Int64?
        public var traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var turnNumber: Int64?

        public init(
            completionCost: Double? = nil,
            completionCostDetails: LangSmith.QueryRunCompletionCostDetails? = nil,
            completionTokenDetails: LangSmith.QueryRunCompletionTokenDetails? = nil,
            completionTokens: Int64? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: String? = nil,
            errorPreview: String? = nil,
            firstTokenTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inputs: JSON? = nil,
            inputsPreview: String? = nil,
            latency: Double? = nil,
            name: String? = nil,
            op: Double? = nil,
            outputs: JSON? = nil,
            outputsPreview: String? = nil,
            promptCost: Double? = nil,
            promptCostDetails: LangSmith.QueryRunPromptCostDetails? = nil,
            promptTokenDetails: LangSmith.QueryRunPromptTokenDetails? = nil,
            promptTokens: Int64? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            totalCost: Double? = nil,
            totalTokens: Int64? = nil,
            traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            turnNumber: Int64? = nil
        ) {
            self.completionCost = completionCost
            self.completionCostDetails = completionCostDetails
            self.completionTokenDetails = completionTokenDetails
            self.completionTokens = completionTokens
            self.endTime = endTime
            self.error = error
            self.errorPreview = errorPreview
            self.firstTokenTime = firstTokenTime
            self.inputs = inputs
            self.inputsPreview = inputsPreview
            self.latency = latency
            self.name = name
            self.op = op
            self.outputs = outputs
            self.outputsPreview = outputsPreview
            self.promptCost = promptCost
            self.promptCostDetails = promptCostDetails
            self.promptTokenDetails = promptTokenDetails
            self.promptTokens = promptTokens
            self.startTime = startTime
            self.threadId = threadId
            self.totalCost = totalCost
            self.totalTokens = totalTokens
            self.traceId = traceId
            self.turnNumber = turnNumber
        }
    }
}
