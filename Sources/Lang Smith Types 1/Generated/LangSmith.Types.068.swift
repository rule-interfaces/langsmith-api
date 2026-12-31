public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptOptimizationResult: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var x: Double
        public var y: Double

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, x: Double, y: Double) {
            self.timestamp = timestamp
            self.x = x
            self.y = y
        }
    }
}
