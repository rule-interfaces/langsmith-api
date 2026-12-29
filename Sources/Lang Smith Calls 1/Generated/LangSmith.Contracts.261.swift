import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Charts {
    public struct Preview: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Charts {
    public var preview: LangSmith.Path.V1.Charts.Preview { .init(contract: contract) }
}

extension LangSmith.Path.V1.Charts.Preview {
    public func callAsFunction(bucketInfo: LangSmith.CustomChartsRequestBase, chart: LangSmith.CustomChartCreatePreview) async throws(LangSmith.Failure) -> LangSmith.SingleCustomChartResponseBase {
        try await self.contract.v1.charts.preview(LangSmithContracts3.V1.Charts.Preview.RequestValues.CallAsFunction(bucketInfo: bucketInfo, chart: chart))
    }
}
