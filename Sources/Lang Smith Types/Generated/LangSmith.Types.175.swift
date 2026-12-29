public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryAgentEntryOutput: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.DirectoryAgentEntryOutput.TypeValue
        public var repoHandle: String
        public var owner: String
        public var commitHash: String
        public var selector: LangSmith.DirectoryDirectorySelector?

        public init(repoHandle: String, owner: String, commitHash: String, selector: LangSmith.DirectoryDirectorySelector? = nil) {
            self.repoHandle = repoHandle
            self.owner = owner
            self.commitHash = commitHash
            self.selector = selector
            self.type = .agent
        }

        private init(type: LangSmith.DirectoryAgentEntryOutput.TypeValue, repoHandle: String, owner: String, commitHash: String, selector: LangSmith.DirectoryDirectorySelector?) {
            self.type = type
            self.repoHandle = repoHandle
            self.owner = owner
            self.commitHash = commitHash
            self.selector = selector
        }
    }
}

extension LangSmith.DirectoryAgentEntryOutput.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.DirectoryAgentEntryOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agent
    }
}
