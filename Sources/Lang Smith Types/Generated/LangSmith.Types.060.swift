public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryGetDirectoryResponse: Hashable, Sendable, JSON.Coded {
        public var commitHash: String
        public var commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var files: [String: LangSmith.DirectoryDirectoryEntryOutput]

        public init(commitHash: String, commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, files: [String: LangSmith.DirectoryDirectoryEntryOutput]) {
            self.commitHash = commitHash
            self.commitId = commitId
            self.files = files
        }
    }
}
