public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackIngestTokenCreate: Hashable, Sendable, JSON.Coded {
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var feedbackKey: String
        public var expiresIn: LangSmith.TimedeltaInput?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var feedbackConfig: LangSmith.FeedbackConfig?

        public init(
            runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            feedbackKey: String,
            expiresIn: LangSmith.TimedeltaInput? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            feedbackConfig: LangSmith.FeedbackConfig? = nil
        ) {
            self.runId = runId
            self.feedbackKey = feedbackKey
            self.expiresIn = expiresIn
            self.expiresAt = expiresAt
            self.sessionId = sessionId
            self.startTime = startTime
            self.feedbackConfig = feedbackConfig
        }
    }
}
