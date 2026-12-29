public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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
    public struct Share: Share.Interface, Sendable {
        public protocol Interface {
            func get(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.DatasetShare?
            func replace(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.Datasets.Share.Request.ReplaceQuery
            ) async throws(LangSmith.Failure) -> LangSmith.DatasetShare
            func delete(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Share: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.Share.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "share"
    }
}

extension LangSmithContracts2.V1.Datasets.Share.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "share"
        HTTP.Query.form(LangSmithContracts2.V1.Datasets.Share.Request.ReplaceQuery.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Share.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("api/v1/datasets/comparative/{}")
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "share"
    }
}

extension LangSmithContracts2.V1.Datasets.Share {
    public enum Request {}
}

extension LangSmithContracts2.V1.Datasets.Share.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var shareProjects: Bool?

        public init(shareProjects: Bool? = nil) {
            self.shareProjects = shareProjects
        }
    }
}
