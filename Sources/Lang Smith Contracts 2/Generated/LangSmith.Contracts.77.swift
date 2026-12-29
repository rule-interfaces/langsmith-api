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
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts2.V1.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Size: Size.Interface, Sendable {
        public protocol Interface {
            func get(
                queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.AnnotationQueues.Size.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.AnnotationQueueSize
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Size: HTTP.Interface {}

extension LangSmithContracts2.V1.AnnotationQueues.Size.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/annotation-queues"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "size"
        HTTP.Query.form(LangSmithContracts2.V1.AnnotationQueues.Size.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Size {
    public enum Request {}
}

extension LangSmithContracts2.V1.AnnotationQueues.Size.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var status: LangSmithContracts2.V1.AnnotationQueues.Size.Request.GetQuery.Status?

        public init(status: LangSmithContracts2.V1.AnnotationQueues.Size.Request.GetQuery.Status? = nil) {
            self.status = status
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Size.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.AnnotationQueues.Size.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case needsMyReview = "needs_my_review"
        case needsOthersReview = "needs_others_review"
        case completed
    }
}
