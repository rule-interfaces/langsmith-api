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
    public struct ThreadsUpdateThreadResponse: Hashable, Sendable, JSON.Coded {
        public var agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: LangSmith.ThreadsUpdateThreadMetadata?
        public var title: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: LangSmith.ThreadsUpdateThreadMetadata? = nil,
            title: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentId = agentId
            self.createdAt = createdAt
            self.id = id
            self.metadata = metadata
            self.title = title
            self.updatedAt = updatedAt
        }
    }
}
