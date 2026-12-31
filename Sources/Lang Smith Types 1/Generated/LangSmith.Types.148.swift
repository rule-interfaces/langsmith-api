public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryCommitInfo: Hashable, Sendable, JSON.Coded {
        public var commitHash: String?
        public var createdAt: String?
        public var id: String?

        public init(commitHash: String? = nil, createdAt: String? = nil, id: String? = nil) {
            self.commitHash = commitHash
            self.createdAt = createdAt
            self.id = id
        }
    }
}
