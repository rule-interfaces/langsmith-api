public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitsExampleRun: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var inputs: JSON?
        public var outputs: JSON?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startTime: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            inputs: JSON? = nil,
            outputs: JSON? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startTime: String? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.outputs = outputs
            self.sessionId = sessionId
            self.startTime = startTime
        }
    }
}
