public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlusPlanTransitionInfo: Hashable, Sendable, JSON.Coded {
        public var transitionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var planTierBefore: String
        public var transitioned: Bool

        public init(transitionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, planTierBefore: String, transitioned: Bool) {
            self.transitionDate = transitionDate
            self.planTierBefore = planTierBefore
            self.transitioned = transitioned
        }
    }
}
