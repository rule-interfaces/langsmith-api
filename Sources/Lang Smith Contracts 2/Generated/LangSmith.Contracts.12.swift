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

extension LangSmithContracts2.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Version: Version.Interface, Sendable {
        public protocol Interface {
            func get(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Datasets.Version.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.DatasetVersion
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Version: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.Version.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "version"
        HTTP.Query.form(LangSmithContracts2.V1.Datasets.Version.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Version {
    public enum Request {}
}

extension LangSmithContracts2.V1.Datasets.Version.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tag: String?

        public init(asOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, tag: String? = nil) {
            self.asOf = asOf
            self.tag = tag
        }
    }
}
