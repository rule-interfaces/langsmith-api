public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commits: Commits.Interface, Sendable {
        public protocol Interface {
            func list(owner: String, repo: String, _ query: LangSmithContracts3.V1.Commits.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.CommitsListCommitsResponse
            func create(owner: String, repo: String, _ request: LangSmithContracts3.V1.Commits.Request.Create) async throws(LangSmith.Failure) -> LangSmith.CommitsCreateCommitResponse
            func get(owner: String, repo: String, commit: String, _ query: LangSmithContracts3.V1.Commits.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.CommitsCommitResponse
        }
    }
}

extension LangSmithContracts3.V1.Commits: HTTP.Interface {}

extension LangSmithContracts3.V1.Commits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/commits"
        \.owner
        \.repo
        HTTP.Query.form(LangSmithContracts3.V1.Commits.Request.ListQuery.self)
    }
}

extension LangSmithContracts3.V1.Commits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/commits"
        \.owner
        \.repo
        HTTP.Body.json(LangSmithContracts3.V1.Commits.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.Commits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/commits"
        \.owner
        \.repo
        \.commit
        HTTP.Query.form(LangSmithContracts3.V1.Commits.Request.GetQuery.self)
    }
}

extension LangSmithContracts3.V1.Commits {
    public enum Request {}
}

extension LangSmithContracts3.V1.Commits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var includeStats: Bool?
        public var limit: Int64?
        public var offset: Int64?
        public var pageSize: Int64?
        public var tag: String?

        public init(cursor: String? = nil, includeStats: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil, pageSize: Int64? = nil, tag: String? = nil) {
            self.cursor = cursor
            self.includeStats = includeStats
            self.limit = limit
            self.offset = offset
            self.pageSize = pageSize
            self.tag = tag
        }
    }
}

extension LangSmithContracts3.V1.Commits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var manifest: JSON
        public var description: String?
        public var parentCommit: String?
        public var skipWebhooks: JSON?

        public init(manifest: JSON, description: String? = nil, parentCommit: String? = nil, skipWebhooks: JSON? = nil) {
            self.manifest = manifest
            self.description = description
            self.parentCommit = parentCommit
            self.skipWebhooks = skipWebhooks
        }
    }
}

extension LangSmithContracts3.V1.Commits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var getExamples: Bool?
        public var include: String?
        public var includeModel: Bool?
        public var isView: Bool?

        public init(getExamples: Bool? = nil, include: String? = nil, includeModel: Bool? = nil, isView: Bool? = nil) {
            self.getExamples = getExamples
            self.include = include
            self.includeModel = includeModel
            self.isView = isView
        }
    }
}
