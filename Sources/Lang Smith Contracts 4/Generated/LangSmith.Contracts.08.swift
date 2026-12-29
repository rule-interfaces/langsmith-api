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
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reviewers: Reviewers.Interface, Sendable {
        public protocol Interface {
            func list(
                queueId: String,
                _ query: LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesListReviewersResponse
            func create(
                queueId: String,
                _ request: LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAddReviewerResponse
            func delete(queueId: String, identityId: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/annotation-queues"
        \.queueId
        "reviewers"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/annotation-queues"
        \.queueId
        "reviewers"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/annotation-queues"
        \.queueId
        "reviewers"
        \.identityId
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var identityId: String
        public var shouldRedistribute: Bool?

        public init(identityId: String, shouldRedistribute: Bool? = nil) {
            self.identityId = identityId
            self.shouldRedistribute = shouldRedistribute
        }
    }
}
