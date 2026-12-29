public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitManifestResponse: Hashable, Sendable, JSON.Coded {
        public var commitHash: String
        public var manifest: JSON
        public var examples: [LangSmith.RepoExampleResponse]?

        public init(commitHash: String, manifest: JSON, examples: [LangSmith.RepoExampleResponse]? = nil) {
            self.commitHash = commitHash
            self.manifest = manifest
            self.examples = examples
        }
    }
}
