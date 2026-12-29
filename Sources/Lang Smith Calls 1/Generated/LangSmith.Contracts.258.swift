public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct Charts: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var charts: LangSmith.Path.V1.Charts { .init(contract: contract) }
}

extension LangSmith.Path.V1.Charts {
    public func create(
        timezone: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        stride: LangSmith.TimedeltaInput? = nil,
        omitData: Bool? = nil,
        afterIndex: Int64? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsResponse {
        try await self.contract.v1.charts.createCharts(
            LangSmithContracts3.V1.Charts.Request.CreateCharts(
                timezone: timezone,
                startTime: startTime,
                endTime: endTime,
                stride: stride,
                omitData: omitData,
                afterIndex: afterIndex,
                tagValueId: tagValueId
            )
        )
    }
}
