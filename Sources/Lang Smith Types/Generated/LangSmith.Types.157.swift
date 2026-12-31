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
    public struct DatasetsV2ExampleWithRuns: Hashable, Sendable, JSON.Coded {
        public var attachmentUrls: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var inputs: JSON?
        public var metadata: JSON?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var outputs: JSON?
        public var runs: [LangSmith.QueryRunResponse]?
        public var sourceRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            attachmentUrls: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            inputs: JSON? = nil,
            metadata: JSON? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            outputs: JSON? = nil,
            runs: [LangSmith.QueryRunResponse]? = nil,
            sourceRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.attachmentUrls = attachmentUrls
            self.createdAt = createdAt
            self.datasetId = datasetId
            self.id = id
            self.inputs = inputs
            self.metadata = metadata
            self.modifiedAt = modifiedAt
            self.name = name
            self.outputs = outputs
            self.runs = runs
            self.sourceRunId = sourceRunId
        }
    }
}
