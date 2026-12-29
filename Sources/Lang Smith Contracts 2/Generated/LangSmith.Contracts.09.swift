public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts2.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UploadExperiment: UploadExperiment.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts2.V1.Datasets.UploadExperiment.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.ExperimentResultsUploadResult
        }
    }
}

extension LangSmithContracts2.V1.Datasets.UploadExperiment: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.UploadExperiment.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/datasets/upload-experiment"
        HTTP.Body.json(LangSmithContracts2.V1.Datasets.UploadExperiment.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.Datasets.UploadExperiment {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.Datasets.UploadExperiment.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var experimentName: String
        public var results: [LangSmith.ExperimentResultRow]
        public var experimentStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var experimentEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var experimentDescription: String?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var datasetName: String?
        public var datasetDescription: String?
        public var summaryExperimentScores: [LangSmith.FeedbackCreateCore]?
        public var experimentMetadata: JSON?

        public init(
            experimentName: String,
            results: [LangSmith.ExperimentResultRow],
            experimentStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            experimentEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            experimentDescription: String? = nil,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            datasetName: String? = nil,
            datasetDescription: String? = nil,
            summaryExperimentScores: [LangSmith.FeedbackCreateCore]? = nil,
            experimentMetadata: JSON? = nil
        ) {
            self.experimentName = experimentName
            self.results = results
            self.experimentStartTime = experimentStartTime
            self.experimentEndTime = experimentEndTime
            self.tagValueIds = tagValueIds
            self.experimentDescription = experimentDescription
            self.datasetId = datasetId
            self.datasetName = datasetName
            self.datasetDescription = datasetDescription
            self.summaryExperimentScores = summaryExperimentScores
            self.experimentMetadata = experimentMetadata
        }
    }
}
