public import JSON
public import JSON_Macros
public import LangSmith_Types_1
public import LangSmith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSnapshotNameResponse: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var tags: [LangSmith.SandboxesSnapshotNameTag]?

        public init(name: String? = nil, tags: [LangSmith.SandboxesSnapshotNameTag]? = nil) {
            self.name = name
            self.tags = tags
        }
    }
}
