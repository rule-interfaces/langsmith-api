public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var byKey: LangSmithContracts2.V1.AnnotationQueues.Runs.ByKey { get }
            var delete: LangSmithContracts2.V1.AnnotationQueues.Runs.Delete { get }
            var resolve: LangSmithContracts2.V1.AnnotationQueues.Runs.Resolve { get }
            func list(
                queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.AnnotationQueues.Runs.Request.ListQuery
            ) async throws(LangSmith.Failure) -> [LangSmith.RunWithAnnotationQueueInfo]
            func create(
                queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.AnnotationQueues.Runs.Request.CreateQuery,
                _ request: LangSmithContracts2.V1.AnnotationQueues.Runs.Request.CreateBody
            ) async throws(LangSmith.Failure) -> [LangSmith.AnnotationQueueRun]
            func update(
                queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                queueRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts2.V1.AnnotationQueues.Runs.Request.Update
            ) async throws(LangSmith.Failure) -> JSON
            func deleteQueueRunId(queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, queueRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs: HTTP.Interface {}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Query.form(LangSmithContracts2.V1.AnnotationQueues.Runs.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v1/annotation-queues/status/{}")
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Query.form(LangSmithContracts2.V1.AnnotationQueues.Runs.Request.CreateQuery.self)
        HTTP.Body.json(LangSmithContracts2.V1.AnnotationQueues.Runs.Request.CreateBody.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts2.V1.AnnotationQueues.Runs.Request.Update.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.DeleteQueueRunId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs {
    public enum Request {}
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var archived: Bool?
        public var includeStats: Bool?
        public var status: LangSmithContracts2.V1.AnnotationQueues.Runs.Request.ListQuery.Status?

        public init(offset: Int64? = nil, limit: Int64? = nil, archived: Bool? = nil, includeStats: Bool? = nil, status: LangSmithContracts2.V1.AnnotationQueues.Runs.Request.ListQuery.Status? = nil) {
            self.offset = offset
            self.limit = limit
            self.archived = archived
            self.includeStats = includeStats
            self.status = status
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var extendTraceRetention: Bool?

        public init(extendTraceRetention: Bool? = nil) {
            self.extendTraceRetention = extendTraceRetention
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case uuidList([Coder::Coder.Text<IETF.RFC.`9562`.UUID>])
        indirect case addRunToQueueRequestList([LangSmith.AddRunToQueueRequest])
        indirect case annotationQueueRunAddList([LangSmith.AnnotationQueueRunAdd])
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var lastReviewedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(lastReviewedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.lastReviewedTime = lastReviewedTime
            self.addedAt = addedAt
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case needsMyReview = "needs_my_review"
        case needsOthersReview = "needs_others_review"
        case completed
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Runs.Request.CreateBody {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .uuidList(try JSON.Array(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .addRunToQueueRequestList(try JSON.Array(LangSmith.AddRunToQueueRequest.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .annotationQueueRunAddList(try JSON.Array(LangSmith.AnnotationQueueRunAdd.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .uuidList(let value): try JSON.Array(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder).json(value)
                case .addRunToQueueRequestList(let value): try JSON.Array(LangSmith.AddRunToQueueRequest.coder).json(value)
                case .annotationQueueRunAddList(let value): try JSON.Array(LangSmith.AnnotationQueueRunAdd.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
