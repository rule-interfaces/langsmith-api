public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectorySkillEntryOutput: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.DirectorySkillEntryOutput.TypeValue
        public var repoHandle: String
        public var owner: String
        public var commitHash: String
        public var selector: LangSmith.DirectoryDirectorySelector?

        public init(repoHandle: String, owner: String, commitHash: String, selector: LangSmith.DirectoryDirectorySelector? = nil) {
            self.repoHandle = repoHandle
            self.owner = owner
            self.commitHash = commitHash
            self.selector = selector
            self.type = .skill
        }

        private init(type: LangSmith.DirectorySkillEntryOutput.TypeValue, repoHandle: String, owner: String, commitHash: String, selector: LangSmith.DirectoryDirectorySelector?) {
            self.type = type
            self.repoHandle = repoHandle
            self.owner = owner
            self.commitHash = commitHash
            self.selector = selector
        }
    }
}

extension LangSmith.DirectorySkillEntryOutput.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.DirectorySkillEntryOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skill
    }
}
