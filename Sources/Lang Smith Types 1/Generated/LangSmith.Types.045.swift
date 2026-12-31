public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddRunToQueueRequest: Hashable, Sendable, JSON.Coded {
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sourceProposedExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, sourceProposedExampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.runId = runId
            self.sourceProposedExampleId = sourceProposedExampleId
        }
    }
}
