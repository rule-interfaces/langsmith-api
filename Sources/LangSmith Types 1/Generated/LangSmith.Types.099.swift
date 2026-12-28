public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct CustomviewsTracingView: Hashable, Sendable, JSON.Coded {
        public var compiled: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var runtimeVersion: Int64
        public var source: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var agentId: String?

        public init(
            compiled: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            runtimeVersion: Int64,
            source: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            agentId: String? = nil
        ) {
            self.compiled = compiled
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.runtimeVersion = runtimeVersion
            self.source = source
            self.updatedAt = updatedAt
            self.agentId = agentId
        }
    }
}
