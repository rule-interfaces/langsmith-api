public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndusersUser: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var traits: JSON
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userId: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, traits: JSON, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, userId: String) {
            self.createdAt = createdAt
            self.traits = traits
            self.updatedAt = updatedAt
            self.userId = userId
        }
    }
}
