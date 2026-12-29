public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunCluster: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var level: Int64
        public var name: String
        public var description: String
        public var numRuns: Int64
        public var parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var parentName: String?
        public var stats: JSON?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            level: Int64,
            name: String,
            description: String,
            numRuns: Int64,
            parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            parentName: String? = nil,
            stats: JSON? = nil
        ) {
            self.id = id
            self.level = level
            self.name = name
            self.description = description
            self.numRuns = numRuns
            self.parentId = parentId
            self.parentName = parentName
            self.stats = stats
        }
    }
}
