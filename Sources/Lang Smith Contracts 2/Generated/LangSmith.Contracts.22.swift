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

extension LangSmithContracts2.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StudioExperiment: StudioExperiment.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts2.V1.Datasets.StudioExperiment.Request.Create) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Datasets.StudioExperiment: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.StudioExperiment.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/datasets/studio_experiment"
        HTTP.Body.json(LangSmithContracts2.V1.Datasets.StudioExperiment.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Datasets.StudioExperiment {
    public enum Request {}
}

extension LangSmithContracts2.V1.Datasets.StudioExperiment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var projectName: String
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var evaluatorRules: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var metadata: JSON?

        public init(projectName: String, datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, evaluatorRules: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, metadata: JSON? = nil) {
            self.projectName = projectName
            self.datasetId = datasetId
            self.evaluatorRules = evaluatorRules
            self.metadata = metadata
        }
    }
}
