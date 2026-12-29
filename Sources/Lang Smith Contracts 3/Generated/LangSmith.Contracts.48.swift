public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            var tags: LangSmithContracts3.V1.Repos.Tags { get }
            var optimizeJob: LangSmithContracts3.V1.Repos.OptimizeJob { get }
            var owners: LangSmithContracts3.V1.Repos.Owners { get }
            var optimizationJobs: LangSmithContracts3.V1.Repos.OptimizationJobs { get }
            func list(_ query: LangSmithContracts3.V1.Repos.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.ListReposResponse
            func create(
                _ request: LangSmithContracts3.V1.Repos.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.Repos.Reply.CreateHeaders, LangSmith.CreateRepoResponse>
            func delete(_ query: LangSmithContracts3.V1.Repos.Request.DeleteQuery) async throws(LangSmith.Failure) -> JSON
            func get(owner: String, repo: String) async throws(LangSmith.Failure) -> LangSmith.GetRepoResponse
            func update(owner: String, repo: String, _ request: LangSmithContracts3.V1.Repos.Request.Update) async throws(LangSmith.Failure) -> LangSmith.GetRepoResponse
            func delete(owner: String, repo: String) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, JSON?>
            func fork(owner: String, repo: String, _ request: LangSmithContracts3.V1.Repos.Request.Fork) async throws(LangSmith.Failure) -> LangSmith.GetRepoResponse
        }
    }
}

extension LangSmithContracts3.V1.Repos: HTTP.Interface {}

extension LangSmithContracts3.V1.Repos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/repos"
        HTTP.Query.form(LangSmithContracts3.V1.Repos.Request.ListQuery.self)
    }
}

extension LangSmithContracts3.V1.Repos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/repos"
        HTTP.Body.json(LangSmithContracts3.V1.Repos.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts3.V1.Repos.Reply.CreateHeaders>, HTTP.Reply.JSON<LangSmith.CreateRepoResponse.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts3.V1.Repos.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.CreateRepoResponse.coder)), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts3.V1.Repos.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/repos"
        HTTP.Query.form(LangSmithContracts3.V1.Repos.Request.DeleteQuery.self).minimum(1, "repo_ids") { $0.repoIds.count }
    }
}

extension LangSmithContracts3.V1.Repos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/repos"
        \.owner
        \.repo
    }
}

extension LangSmithContracts3.V1.Repos.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/repos"
        \.owner
        \.repo
        HTTP.Body.json(LangSmithContracts3.V1.Repos.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.Repos.DeleteOwner: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/repos"
        \.owner
        \.repo
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<JSON.Codec>>>, LangSmith.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(JSON.coder))), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts3.V1.Repos.Fork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/repos"
        \.owner
        \.repo
        "fork"
        HTTP.Body.json(LangSmithContracts3.V1.Repos.Request.Fork.self)
    }
}

extension LangSmithContracts3.V1.Repos {
    public enum Request {}
}

extension LangSmithContracts3.V1.Repos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var pageSize: Int64?
        public var cursor: String?
        public var withLatestManifest: Bool?
        public var includeOwners: Bool?
        public var tenantHandle: String?
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var query: String?
        public var hasCommits: Bool?
        public var tags: [String]?
        public var isArchived: LangSmithContracts3.V1.Repos.Request.ListQuery.IsArchived?
        public var isPublic: LangSmithContracts3.V1.Repos.Request.ListQuery.IsPublic?
        public var upstreamRepoOwner: String?
        public var upstreamRepoHandle: String?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var repoType: LangSmithContracts3.V1.Repos.Request.ListQuery.RepoType?
        public var repoTypes: [LangSmithContracts3.V1.Repos.Request.ListQuery.RepoTypes]?
        public var source: LangSmithContracts3.V1.Repos.Request.ListQuery.Source?
        public var sortField: LangSmithContracts3.V1.Repos.Request.ListQuery.SortField?
        public var sortDirection: String?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            pageSize: Int64? = nil,
            cursor: String? = nil,
            withLatestManifest: Bool? = nil,
            includeOwners: Bool? = nil,
            tenantHandle: String? = nil,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            query: String? = nil,
            hasCommits: Bool? = nil,
            tags: [String]? = nil,
            isArchived: LangSmithContracts3.V1.Repos.Request.ListQuery.IsArchived? = nil,
            isPublic: LangSmithContracts3.V1.Repos.Request.ListQuery.IsPublic? = nil,
            upstreamRepoOwner: String? = nil,
            upstreamRepoHandle: String? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            repoType: LangSmithContracts3.V1.Repos.Request.ListQuery.RepoType? = nil,
            repoTypes: [LangSmithContracts3.V1.Repos.Request.ListQuery.RepoTypes]? = nil,
            source: LangSmithContracts3.V1.Repos.Request.ListQuery.Source? = nil,
            sortField: LangSmithContracts3.V1.Repos.Request.ListQuery.SortField? = nil,
            sortDirection: String? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.pageSize = pageSize
            self.cursor = cursor
            self.withLatestManifest = withLatestManifest
            self.includeOwners = includeOwners
            self.tenantHandle = tenantHandle
            self.tenantId = tenantId
            self.query = query
            self.hasCommits = hasCommits
            self.tags = tags
            self.isArchived = isArchived
            self.isPublic = isPublic
            self.upstreamRepoOwner = upstreamRepoOwner
            self.upstreamRepoHandle = upstreamRepoHandle
            self.tagValueId = tagValueId
            self.repoType = repoType
            self.repoTypes = repoTypes
            self.source = source
            self.sortField = sortField
            self.sortDirection = sortDirection
        }
    }
}

extension LangSmithContracts3.V1.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var repoHandle: String
        public var isPublic: Bool
        public var tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var description: String?
        public var readme: String?
        public var tags: [String]?
        public var repoType: LangSmithContracts3.V1.Repos.Request.Create.RepoType?
        public var source: LangSmithContracts3.V1.Repos.Request.Create.Source?
        public var restrictedMode: Bool?

        public init(
            repoHandle: String,
            isPublic: Bool,
            tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            description: String? = nil,
            readme: String? = nil,
            tags: [String]? = nil,
            repoType: LangSmithContracts3.V1.Repos.Request.Create.RepoType? = nil,
            source: LangSmithContracts3.V1.Repos.Request.Create.Source? = nil,
            restrictedMode: Bool? = nil
        ) {
            self.repoHandle = repoHandle
            self.isPublic = isPublic
            self.tagValueIds = tagValueIds
            self.description = description
            self.readme = readme
            self.tags = tags
            self.repoType = repoType
            self.source = source
            self.restrictedMode = restrictedMode
        }
    }
}

extension LangSmithContracts3.V1.Repos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var repoIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(repoIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.repoIds = repoIds
        }
    }
}

extension LangSmithContracts3.V1.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var readme: String?
        public var tags: [String]?
        public var isPublic: Bool?
        public var isArchived: Bool?
        public var restrictedMode: Bool?

        public init(description: String? = nil, readme: String? = nil, tags: [String]? = nil, isPublic: Bool? = nil, isArchived: Bool? = nil, restrictedMode: Bool? = nil) {
            self.description = description
            self.readme = readme
            self.tags = tags
            self.isPublic = isPublic
            self.isArchived = isArchived
            self.restrictedMode = restrictedMode
        }
    }
}

extension LangSmithContracts3.V1.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        public var repoHandle: String
        public var tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var readme: String?
        public var description: String?
        public var tags: [String]?
        public var isPublic: Bool?

        public init(
            repoHandle: String,
            tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            readme: String? = nil,
            description: String? = nil,
            tags: [String]? = nil,
            isPublic: Bool? = nil
        ) {
            self.repoHandle = repoHandle
            self.tagValueIds = tagValueIds
            self.readme = readme
            self.description = description
            self.tags = tags
            self.isPublic = isPublic
        }
    }
}

extension LangSmithContracts3.V1.Repos {
    public enum Reply {}
}

extension LangSmithContracts3.V1.Repos.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery.IsArchived {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery.IsPublic {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery.RepoType {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery.RepoTypes {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery {
    public enum IsArchived: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case allow
        case `false`
    }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery {
    public enum IsPublic: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery {
    public enum RepoType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case prompt
        case file
        case agent
        case skill
    }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery {
    public enum RepoTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case prompt
        case file
        case agent
        case skill
    }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
    }
}

extension LangSmithContracts3.V1.Repos.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case numLikes = "num_likes"
        case numDownloads = "num_downloads"
        case numViews = "num_views"
        case updatedAt = "updated_at"
        case relevance
    }
}

extension LangSmithContracts3.V1.Repos.Request.Create.RepoType {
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

extension LangSmithContracts3.V1.Repos.Request.Create.Source {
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

extension LangSmithContracts3.V1.Repos.Request.Create {
    public enum RepoType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompt
        case file
        case agent
        case skill
        case other(String)
    }
}

extension LangSmithContracts3.V1.Repos.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case other(String)
    }
}

extension LangSmithContracts3.V1.Repos.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts3.V1.Repos.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
