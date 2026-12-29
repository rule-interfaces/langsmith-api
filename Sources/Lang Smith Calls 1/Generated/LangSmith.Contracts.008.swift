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
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(datasetId: String, _ query: LangSmithContracts.API.V2.Datasets.Versions.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.DatasetsListDatasetVersionsV2Response
        }
    }
}

extension LangSmithContracts.API.V2.Datasets.Versions: HTTP.Interface {}

extension LangSmithContracts.API.V2.Datasets.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/datasets"
        \.datasetId
        "versions"
        HTTP.Query.form(LangSmithContracts.API.V2.Datasets.Versions.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Datasets.Versions {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Datasets.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var exampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pageSize: Int64?
        public var cursor: String?

        public init(search: String? = nil, exampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.search = search
            self.exampleId = exampleId
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}
