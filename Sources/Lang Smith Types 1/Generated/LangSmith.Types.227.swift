public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryCommitSelector: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.DirectoryCommitSelector.TypeValue
        public var commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.commitId = commitId
            self.type = .commit
        }

        private init(type: LangSmith.DirectoryCommitSelector.TypeValue, commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.type = type
            self.commitId = commitId
        }
    }
}

extension LangSmith.DirectoryCommitSelector.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.DirectoryCommitSelector {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commit = "COMMIT"
    }
}
