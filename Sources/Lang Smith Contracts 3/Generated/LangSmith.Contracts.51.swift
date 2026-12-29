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

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            var like: LangSmithContracts3.V1.Comments.Like { get }
            func list(owner: String, repo: String, _ query: LangSmithContracts3.V1.Comments.Request.ListOwnerRepoQuery) async throws(LangSmith.Failure) -> LangSmith.ListCommentsResponse
            func create(owner: String, repo: String, _ request: LangSmithContracts3.V1.Comments.Request.CreateOwnerRepoRequest) async throws(LangSmith.Failure) -> JSON
            func list(
                owner: String,
                repo: String,
                parentCommentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts3.V1.Comments.Request.ListOwnerRepoParentCommentIdQuery
            ) async throws(LangSmith.Failure) -> LangSmith.ListCommentsResponse
            func create(
                owner: String,
                repo: String,
                parentCommentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts3.V1.Comments.Request.CreateOwnerRepoParentCommentId
            ) async throws(LangSmith.Failure) -> LangSmith.Comment
        }
    }
}

extension LangSmithContracts3.V1.Comments: HTTP.Interface {}

extension LangSmithContracts3.V1.Comments.ListOwnerRepoQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/comments"
        \.owner
        \.repo
        HTTP.Query.form(LangSmithContracts3.V1.Comments.Request.ListOwnerRepoQuery.self)
    }
}

extension LangSmithContracts3.V1.Comments.CreateOwnerRepoRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/comments"
        \.owner
        \.repo
        HTTP.Body.json(LangSmithContracts3.V1.Comments.Request.CreateOwnerRepoRequest.self)
    }
}

extension LangSmithContracts3.V1.Comments.ListOwnerRepoParentCommentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/comments"
        \.owner
        \.repo
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts3.V1.Comments.Request.ListOwnerRepoParentCommentIdQuery.self)
    }
}

extension LangSmithContracts3.V1.Comments.CreateOwnerRepoParentCommentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/comments"
        \.owner
        \.repo
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts3.V1.Comments.Request.CreateOwnerRepoParentCommentId.self)
    }
}

extension LangSmithContracts3.V1.Comments {
    public enum Request {}
}

extension LangSmithContracts3.V1.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOwnerRepoQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension LangSmithContracts3.V1.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOwnerRepoRequest: Hashable, Sendable, JSON.Coded {
        public var content: String

        public init(content: String) {
            self.content = content
        }
    }
}

extension LangSmithContracts3.V1.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOwnerRepoParentCommentIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension LangSmithContracts3.V1.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOwnerRepoParentCommentId: Hashable, Sendable, JSON.Coded {
        public var content: String

        public init(content: String) {
            self.content = content
        }
    }
}
