public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Datasets.Examples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func update(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.Datasets.Examples.Metadata.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.ExamplesBulkUpdateMetadataResponse
        }
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Metadata: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Metadata.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "examples/metadata"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Datasets.Examples.Metadata.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Metadata {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Metadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var operations: [LangSmith.ExamplesMetadataOperation]

        public init(exampleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], operations: [LangSmith.ExamplesMetadataOperation]) {
            self.exampleIds = exampleIds
            self.operations = operations
        }
    }
}
