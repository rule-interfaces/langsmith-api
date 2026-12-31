public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resource: Hashable, Sendable, JSON.Coded {
        public var taggingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var resourceName: String
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(taggingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, resourceName: String, resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.taggingId = taggingId
            self.resourceName = resourceName
            self.resourceId = resourceId
        }
    }
}
