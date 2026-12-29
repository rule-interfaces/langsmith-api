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
public import Lang_Smith_Types

extension LangSmithContracts2.V1.Public.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SessionsBulk: SessionsBulk.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts2.V1.Public.Datasets.SessionsBulk.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.TracerSession]
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.SessionsBulk: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Datasets.SessionsBulk.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/public/datasets/sessions-bulk"
        HTTP.Query.form(LangSmithContracts2.V1.Public.Datasets.SessionsBulk.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.SessionsBulk {
    public enum Request {}
}

extension LangSmithContracts2.V1.Public.Datasets.SessionsBulk.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var shareTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(shareTokens: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.shareTokens = shareTokens
        }
    }
}
