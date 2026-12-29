public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts2.V1.AnnotationQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Populate: Populate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts2.V1.AnnotationQueues.Populate.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Populate: HTTP.Interface {}

extension LangSmithContracts2.V1.AnnotationQueues.Populate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/annotation-queues/populate"
        HTTP.Body.json(LangSmithContracts2.V1.AnnotationQueues.Populate.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.AnnotationQueues.Populate {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.AnnotationQueues.Populate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var extendTraceRetention: Bool?

        public init(queueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], extendTraceRetention: Bool? = nil) {
            self.queueId = queueId
            self.sessionIds = sessionIds
            self.extendTraceRetention = extendTraceRetention
        }
    }
}
