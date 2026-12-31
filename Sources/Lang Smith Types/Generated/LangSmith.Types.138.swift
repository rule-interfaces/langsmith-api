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
    public struct TagValueWithTaggings: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var taggings: [LangSmith.Tagging]?

        public init(
            value: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            taggings: [LangSmith.Tagging]? = nil
        ) {
            self.value = value
            self.id = id
            self.tagKeyId = tagKeyId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.taggings = taggings
        }
    }
}
