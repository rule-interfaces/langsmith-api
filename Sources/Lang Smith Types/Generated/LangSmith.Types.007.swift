public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaggingsResponse: Hashable, Sendable, JSON.Coded {
        public var tagKey: String
        public var tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tagValue: String
        public var tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var resources: LangSmith.TaggingsByResourceType

        public init(
            tagKey: String,
            tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tagValue: String,
            tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            resources: LangSmith.TaggingsByResourceType
        ) {
            self.tagKey = tagKey
            self.tagKeyId = tagKeyId
            self.tagValue = tagValue
            self.tagValueId = tagValueId
            self.resources = resources
        }
    }
}
