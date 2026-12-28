public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptimizePromptResponse: Hashable, Sendable, JSON.Coded {
        public var optimizationJobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(optimizationJobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.optimizationJobId = optimizationJobId
        }
    }
}
