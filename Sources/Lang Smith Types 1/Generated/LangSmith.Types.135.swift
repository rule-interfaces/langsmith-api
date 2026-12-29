public import Coder
public import IETF_RFC_3339
public import IETF_RFC_4648
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitsCommitWithLookups: Hashable, Sendable, JSON.Coded {
        public var commitHash: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var exampleRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var fullName: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var manifest: JSON?
        public var manifestSha: IETF.RFC.`4648`.Base64.Bytes?
        public var numDownloads: Int64?
        public var numViews: Int64?
        public var parentCommitHash: String?
        public var parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            commitHash: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            exampleRunIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            fullName: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            manifest: JSON? = nil,
            manifestSha: IETF.RFC.`4648`.Base64.Bytes? = nil,
            numDownloads: Int64? = nil,
            numViews: Int64? = nil,
            parentCommitHash: String? = nil,
            parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.commitHash = commitHash
            self.createdAt = createdAt
            self.description = description
            self.exampleRunIds = exampleRunIds
            self.fullName = fullName
            self.id = id
            self.manifest = manifest
            self.manifestSha = manifestSha
            self.numDownloads = numDownloads
            self.numViews = numViews
            self.parentCommitHash = parentCommitHash
            self.parentId = parentId
            self.repoId = repoId
            self.updatedAt = updatedAt
        }
    }
}
