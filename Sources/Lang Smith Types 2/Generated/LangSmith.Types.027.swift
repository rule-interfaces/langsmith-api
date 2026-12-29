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
    public struct ExampleWithRunsCH: Hashable, Sendable, JSON.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var inputs: JSON
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var runs: [LangSmith.RunComparisonView]
        public var outputs: JSON?
        public var sourceRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceRunStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sourceTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sourceThreadId: String?
        public var attachmentUrls: JSON?

        public init(
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            inputs: JSON,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            runs: [LangSmith.RunComparisonView],
            outputs: JSON? = nil,
            sourceRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceRunStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sourceTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sourceThreadId: String? = nil,
            attachmentUrls: JSON? = nil
        ) {
            self.datasetId = datasetId
            self.inputs = inputs
            self.id = id
            self.name = name
            self.runs = runs
            self.outputs = outputs
            self.sourceRunId = sourceRunId
            self.sourceSessionId = sourceSessionId
            self.sourceRunStartTime = sourceRunStartTime
            self.sourceTraceId = sourceTraceId
            self.metadata = metadata
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.sourceThreadId = sourceThreadId
            self.attachmentUrls = attachmentUrls
        }
    }
}
