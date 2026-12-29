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

extension LangSmithContracts2.V1.Public.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var query: LangSmithContracts2.V1.Public.Datasets.Runs.Query { get }
            var generateQuery: LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery { get }
            var stats: LangSmithContracts2.V1.Public.Datasets.Runs.Stats { get }
            func get(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.Public.Datasets.Runs.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.RunPublicDataset
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "datasets/runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts2.V1.Public.Datasets.Runs.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Runs {
    public enum Request {}
}

extension LangSmithContracts2.V1.Public.Datasets.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var excludeS3StoredAttributes: Bool?

        public init(excludeS3StoredAttributes: Bool? = nil) {
            self.excludeS3StoredAttributes = excludeS3StoredAttributes
        }
    }
}
