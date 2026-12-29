public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Datasets {
    public struct Comparative: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Datasets {
    public var comparative: LangSmith.Path.V1.Datasets.Comparative { .init(contract: contract) }
}

extension LangSmith.Path.V1.Datasets.Comparative {
    public func create(
        experimentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        name: String? = nil,
        description: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        extra: JSON? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ComparativeExperimentBase {
        try await self.contract.v1.datasets.comparative.create(
            LangSmithContracts2.V1.Datasets.Comparative.Request.Create(
                experimentIds: experimentIds,
                id: id,
                name: name,
                description: description,
                createdAt: createdAt,
                modifiedAt: modifiedAt,
                referenceDatasetId: referenceDatasetId,
                extra: extra
            )
        )
    }
}
