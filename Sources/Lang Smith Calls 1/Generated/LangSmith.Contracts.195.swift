public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Datasets {
    public struct UploadExperiment: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Datasets {
    public var uploadExperiment: LangSmith.Path.V1.Datasets.UploadExperiment { .init(contract: contract) }
}

extension LangSmith.Path.V1.Datasets.UploadExperiment {
    public func callAsFunction(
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
    ) async throws(LangSmith.Failure) -> LangSmith.ExperimentResultsUploadResult {
        try await self.contract.v1.datasets.uploadExperiment(
            LangSmithContracts2.V1.Datasets.UploadExperiment.RequestValues.CallAsFunction(
                experimentName: experimentName,
                results: results,
                experimentStartTime: experimentStartTime,
                experimentEndTime: experimentEndTime,
                tagValueIds: tagValueIds,
                experimentDescription: experimentDescription,
                datasetId: datasetId,
                datasetName: datasetName,
                datasetDescription: datasetDescription,
                summaryExperimentScores: summaryExperimentScores,
                experimentMetadata: experimentMetadata
            )
        )
    }
}
