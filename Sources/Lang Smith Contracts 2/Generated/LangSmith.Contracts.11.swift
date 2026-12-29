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
public import Lang_Smith_Types_1

extension LangSmithContracts2.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var diff: LangSmithContracts2.V1.Datasets.Versions.Diff { get }
            func list(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.Datasets.Versions.Request.ListQuery
            ) async throws(LangSmith.Failure) -> [LangSmith.DatasetVersion]
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Versions: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "versions"
        HTTP.Query.form(LangSmithContracts2.V1.Datasets.Versions.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Versions {
    public enum Request {}
}

extension LangSmithContracts2.V1.Datasets.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var example: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var limit: Int64?
        public var offset: Int64?

        public init(search: String? = nil, example: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.search = search
            self.example = example
            self.limit = limit
            self.offset = offset
        }
    }
}
