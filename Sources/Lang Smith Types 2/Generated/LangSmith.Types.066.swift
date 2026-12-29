public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitsCommitResponse: Hashable, Sendable, JSON.Coded {
        public var commitHash: String?
        public var description: String?
        public var examples: [LangSmith.CommitsExampleRun]?
        public var isDraft: Bool?
        public var manifest: JSON?
        public var modelConfig: JSON?
        public var modelProvider: String?

        public init(
            commitHash: String? = nil,
            description: String? = nil,
            examples: [LangSmith.CommitsExampleRun]? = nil,
            isDraft: Bool? = nil,
            manifest: JSON? = nil,
            modelConfig: JSON? = nil,
            modelProvider: String? = nil
        ) {
            self.commitHash = commitHash
            self.description = description
            self.examples = examples
            self.isDraft = isDraft
            self.manifest = manifest
            self.modelConfig = modelConfig
            self.modelProvider = modelProvider
        }
    }
}
