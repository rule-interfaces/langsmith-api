public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSOEmailVerificationStatusResponse: Hashable, Sendable, JSON.Coded {
        public var emailConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(emailConfirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.emailConfirmedAt = emailConfirmedAt
        }
    }
}
