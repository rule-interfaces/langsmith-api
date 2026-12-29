public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryAgentEntryInput: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.DirectoryAgentEntryInput.TypeValue
        public var repoHandle: String
        public var commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var selector: LangSmith.DirectoryDirectorySelector?

        public init(repoHandle: String, commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, selector: LangSmith.DirectoryDirectorySelector? = nil) {
            self.repoHandle = repoHandle
            self.commitId = commitId
            self.selector = selector
            self.type = .agent
        }

        private init(type: LangSmith.DirectoryAgentEntryInput.TypeValue, repoHandle: String, commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?, selector: LangSmith.DirectoryDirectorySelector?) {
            self.type = type
            self.repoHandle = repoHandle
            self.commitId = commitId
            self.selector = selector
        }
    }
}

extension LangSmith.DirectoryAgentEntryInput.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.DirectoryAgentEntryInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agent
    }
}
