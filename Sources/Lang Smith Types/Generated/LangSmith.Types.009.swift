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
    public struct TagKeyWithValues: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var values: [LangSmith.TagValue]
        public var description: String?

        public init(
            key: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            values: [LangSmith.TagValue],
            description: String? = nil
        ) {
            self.key = key
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.values = values
            self.description = description
        }
    }
}
