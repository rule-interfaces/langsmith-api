public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepoTag: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var commitHash: String
        public var tagName: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            commitHash: String,
            tagName: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.repoId = repoId
            self.commitId = commitId
            self.commitHash = commitHash
            self.tagName = tagName
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
