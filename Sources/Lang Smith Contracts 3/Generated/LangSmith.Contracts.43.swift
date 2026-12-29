public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.ListTagsResponse
            func list(owner: String, repo: String) async throws(LangSmith.Failure) -> [LangSmith.RepoTag]
            func create(owner: String, repo: String, _ request: LangSmithContracts3.V1.Repos.Tags.Request.Create) async throws(LangSmith.Failure) -> LangSmith.RepoTag
            func get(owner: String, repo: String, tagName: String) async throws(LangSmith.Failure) -> LangSmith.RepoTag
            func update(owner: String, repo: String, tagName: String, _ request: LangSmithContracts3.V1.Repos.Tags.Request.Update) async throws(LangSmith.Failure) -> LangSmith.RepoTag
            func delete(owner: String, repo: String, tagName: String) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Repos.Tags: HTTP.Interface {}

extension LangSmithContracts3.V1.Repos.Tags.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/repos/tags"
        HTTP.Query.form(LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.self)
    }
}

extension LangSmithContracts3.V1.Repos.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/repos"
        \.owner
        \.repo
        "tags"
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/repos"
        \.owner
        \.repo
        "tags"
        HTTP.Body.json(LangSmithContracts3.V1.Repos.Tags.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.Repos.Tags.GetOwner: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/repos"
        \.owner
        \.repo
        "tags"
        \.tagName
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/repos"
        \.owner
        \.repo
        "tags"
        \.tagName
        HTTP.Body.json(LangSmithContracts3.V1.Repos.Tags.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/repos"
        \.owner
        \.repo
        "tags"
        \.tagName
    }
}

extension LangSmithContracts3.V1.Repos.Tags {
    public enum Request {}
}

extension LangSmithContracts3.V1.Repos.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var tenantHandle: String?
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var query: String?
        public var hasCommits: Bool?
        public var tags: [String]?
        public var isArchived: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.IsArchived?
        public var isPublic: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.IsPublic?
        public var upstreamRepoOwner: String?
        public var upstreamRepoHandle: String?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var repoType: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.RepoType?
        public var repoTypes: [LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.RepoTypes]?
        public var source: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.Source?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            tenantHandle: String? = nil,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            query: String? = nil,
            hasCommits: Bool? = nil,
            tags: [String]? = nil,
            isArchived: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.IsArchived? = nil,
            isPublic: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.IsPublic? = nil,
            upstreamRepoOwner: String? = nil,
            upstreamRepoHandle: String? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            repoType: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.RepoType? = nil,
            repoTypes: [LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.RepoTypes]? = nil,
            source: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.Source? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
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
            self.limit = limit
            self.offset = offset
        }
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tagName: String
        public var commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var skipWebhooks: LangSmithContracts3.V1.Repos.Tags.Request.Create.SkipWebhooks?

        public init(tagName: String, commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, skipWebhooks: LangSmithContracts3.V1.Repos.Tags.Request.Create.SkipWebhooks? = nil) {
            self.tagName = tagName
            self.commitId = commitId
            self.skipWebhooks = skipWebhooks
        }
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var skipWebhooks: LangSmithContracts3.V1.Repos.Tags.Request.Update.SkipWebhooks?

        public init(commitId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, skipWebhooks: LangSmithContracts3.V1.Repos.Tags.Request.Update.SkipWebhooks? = nil) {
            self.commitId = commitId
            self.skipWebhooks = skipWebhooks
        }
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.IsArchived {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.IsPublic {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.RepoType {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.RepoTypes {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.Source {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.GetQuery {
    public enum IsArchived: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case allow
        case `false`
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.GetQuery {
    public enum IsPublic: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.GetQuery {
    public enum RepoType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case prompt
        case file
        case agent
        case skill
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.GetQuery {
    public enum RepoTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case prompt
        case file
        case agent
        case skill
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.GetQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case external
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.Create.SkipWebhooks {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.Create {
    public enum SkipWebhooks: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case list([Coder::Coder.Text<IETF.RFC.`9562`.UUID>])
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.Update.SkipWebhooks {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts3.V1.Repos.Tags.Request.Update {
    public enum SkipWebhooks: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case list([Coder::Coder.Text<IETF.RFC.`9562`.UUID>])
        case other(JSON)
    }
}
