public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepoWithLookups: Hashable, Sendable, JSON.Coded {
        public var repoHandle: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isPublic: Bool
        public var isArchived: Bool
        public var tags: [String]
        public var repoType: LangSmith.RepoWithLookups.RepoType
        public var fullName: String
        public var numLikes: Int64
        public var numDownloads: Int64
        public var numViews: Int64
        public var numCommits: Int64
        public var description: String?
        public var readme: String?
        public var restrictedMode: Bool?
        public var originalRepoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var upstreamRepoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var commitTags: [String]?
        public var source: LangSmith.RepoWithLookups.Source?
        public var owner: String?
        public var likedByAuthUser: Bool?
        public var lastCommitHash: String?
        public var createdBy: String?
        public var originalRepoFullName: String?
        public var upstreamRepoFullName: String?
        public var latestCommitManifest: LangSmith.CommitManifestResponse?
        public var owners: [LangSmith.RepoOwner]?

        public init(
            repoHandle: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isPublic: Bool,
            isArchived: Bool,
            tags: [String],
            repoType: LangSmith.RepoWithLookups.RepoType,
            fullName: String,
            numLikes: Int64,
            numDownloads: Int64,
            numViews: Int64,
            numCommits: Int64,
            description: String? = nil,
            readme: String? = nil,
            restrictedMode: Bool? = nil,
            originalRepoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            upstreamRepoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            commitTags: [String]? = nil,
            source: LangSmith.RepoWithLookups.Source? = nil,
            owner: String? = nil,
            likedByAuthUser: Bool? = nil,
            lastCommitHash: String? = nil,
            createdBy: String? = nil,
            originalRepoFullName: String? = nil,
            upstreamRepoFullName: String? = nil,
            latestCommitManifest: LangSmith.CommitManifestResponse? = nil,
            owners: [LangSmith.RepoOwner]? = nil
        ) {
            self.repoHandle = repoHandle
            self.id = id
            self.tenantId = tenantId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.isPublic = isPublic
            self.isArchived = isArchived
            self.tags = tags
            self.repoType = repoType
            self.fullName = fullName
            self.numLikes = numLikes
            self.numDownloads = numDownloads
            self.numViews = numViews
            self.numCommits = numCommits
            self.description = description
            self.readme = readme
            self.restrictedMode = restrictedMode
            self.originalRepoId = originalRepoId
            self.upstreamRepoId = upstreamRepoId
            self.commitTags = commitTags
            self.source = source
            self.owner = owner
            self.likedByAuthUser = likedByAuthUser
            self.lastCommitHash = lastCommitHash
            self.createdBy = createdBy
            self.originalRepoFullName = originalRepoFullName
            self.upstreamRepoFullName = upstreamRepoFullName
            self.latestCommitManifest = latestCommitManifest
            self.owners = owners
        }
    }
}

extension LangSmith.RepoWithLookups.RepoType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prompt": .prompt
            case "file": .file
            case "agent": .agent
            case "skill": .skill
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prompt: "prompt"
        case .file: "file"
        case .agent: "agent"
        case .skill: "skill"
        case .other(let value): value
        }
    }
}

extension LangSmith.RepoWithLookups.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "external": .external
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .external: "external"
        case .other(let value): value
        }
    }
}

extension LangSmith.RepoWithLookups {
    public enum RepoType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompt
        case file
        case agent
        case skill
        case other(String)
    }
}

extension LangSmith.RepoWithLookups {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case other(String)
    }
}
