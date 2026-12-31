public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationQueueRun: Hashable, Sendable, JSON.Coded {
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var lastReviewedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sourceProposedExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            lastReviewedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sourceProposedExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.runId = runId
            self.queueId = queueId
            self.id = id
            self.lastReviewedTime = lastReviewedTime
            self.addedAt = addedAt
            self.sourceProposedExampleId = sourceProposedExampleId
        }
    }
}
