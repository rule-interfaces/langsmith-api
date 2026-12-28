public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRunClusterResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var numChildren: Int64
        public var level: Int64
        public var name: String
        public var description: String
        public var parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, numChildren: Int64, level: Int64, name: String, description: String, parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.id = id
            self.numChildren = numChildren
            self.level = level
            self.name = name
            self.description = description
            self.parentId = parentId
        }
    }
}
