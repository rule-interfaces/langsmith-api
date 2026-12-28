public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddRunToQueueByKeyRequest: Hashable, Sendable, JSON.Coded {
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var sourceProposedExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sourceProposedExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.runId = runId
            self.sessionId = sessionId
            self.startTime = startTime
            self.sourceProposedExampleId = sourceProposedExampleId
        }
    }
}
