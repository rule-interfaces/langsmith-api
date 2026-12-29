public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(
                queueId: String,
                _ query: LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Count.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.AnnotationqueuesAnnotationQueueItemCountResponse
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Count: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/annotation-queues"
        \.queueId
        "items/count"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Count.Request.GetQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Count {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var status: String
        public var startTime: String?
        public var endTime: String?
        public var minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var agreement: String?
        public var hasUnresolvedKeys: Bool?

        public init(
            status: String,
            startTime: String? = nil,
            endTime: String? = nil,
            minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sourceRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            agreement: String? = nil,
            hasUnresolvedKeys: Bool? = nil
        ) {
            self.status = status
            self.startTime = startTime
            self.endTime = endTime
            self.minStartTime = minStartTime
            self.maxStartTime = maxStartTime
            self.sourceRuleId = sourceRuleId
            self.agreement = agreement
            self.hasUnresolvedKeys = hasUnresolvedKeys
        }
    }
}
