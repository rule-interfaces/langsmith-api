public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentplatformAgentRuntimeBinding: Hashable, Sendable, JSON.Coded {
        public var agentEnvironmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sourceId: String

        public init(agentEnvironmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, sourceId: String) {
            self.agentEnvironmentId = agentEnvironmentId
            self.id = id
            self.sourceId = sourceId
        }
    }
}
