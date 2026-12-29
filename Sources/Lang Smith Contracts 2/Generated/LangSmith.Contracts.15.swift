public import Byte
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import Lang_Smith_Types

extension LangSmithContracts2.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OpenaiFt: OpenaiFt.Interface, Sendable {
        public protocol Interface {
            func get(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Datasets.OpenaiFt.Request.GetQuery) async throws(LangSmith.Failure) -> [Byte]
        }
    }
}

extension LangSmithContracts2.V1.Datasets.OpenaiFt: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.OpenaiFt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "openai_ft"
        HTTP.Query.form(LangSmithContracts2.V1.Datasets.OpenaiFt.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, LangSmith.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts2.V1.Datasets.OpenaiFt {
    public enum Request {}
}

extension LangSmithContracts2.V1.Datasets.OpenaiFt.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.asOf = asOf
        }
    }
}
