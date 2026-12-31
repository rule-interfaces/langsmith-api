public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagTransitionsTagTransition: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var fromCommitHash: String?
        public var fromCommitId: String?
        public var id: String?
        public var performedBy: String?
        public var performedByName: String?
        public var repoId: String?
        public var tagName: String?
        public var toCommitHash: String?
        public var toCommitId: String?

        public init(
            createdAt: String? = nil,
            fromCommitHash: String? = nil,
            fromCommitId: String? = nil,
            id: String? = nil,
            performedBy: String? = nil,
            performedByName: String? = nil,
            repoId: String? = nil,
            tagName: String? = nil,
            toCommitHash: String? = nil,
            toCommitId: String? = nil
        ) {
            self.createdAt = createdAt
            self.fromCommitHash = fromCommitHash
            self.fromCommitId = fromCommitId
            self.id = id
            self.performedBy = performedBy
            self.performedByName = performedByName
            self.repoId = repoId
            self.tagName = tagName
            self.toCommitHash = toCommitHash
            self.toCommitId = toCommitId
        }
    }
}
