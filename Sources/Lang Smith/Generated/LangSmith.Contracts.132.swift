public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct Chart: Sendable {
        package let contract: LangSmithContracts.API
        package let chartId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func chart(_ chartId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Chart { .init(contract: contract, chartId: chartId) }
}

extension LangSmith.Path.V1.Chart {
    public func get(
        accessScope: LangSmithContracts3.V1.Charts.Request.GetQuery.AccessScope? = nil,
        timezone: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        stride: LangSmith.TimedeltaInput? = nil,
        omitData: Bool? = nil,
        afterIndex: Int64? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(LangSmith.Failure) -> LangSmithContracts3.V1.Charts.Reply.Get {
        try await self.contract.v1.charts.get(
            chartId: self.chartId,
            LangSmithContracts3.V1.Charts.Request.GetQuery(accessScope: accessScope),
            LangSmithContracts3.V1.Charts.Request.Get(timezone: timezone, startTime: startTime, endTime: endTime, stride: stride, omitData: omitData, afterIndex: afterIndex, tagValueId: tagValueId)
        )
    }

    public func update(
        accessScope: LangSmithContracts3.V1.Charts.Request.UpdateQuery.AccessScope? = nil,
        title: String? = nil,
        description: String? = nil,
        index: Int64? = nil,
        chartType: LangSmithContracts3.V1.Charts.Request.Update.ChartType? = nil,
        series: [LangSmith.CustomChartSeriesUpdate]? = nil,
        sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        metadata: JSON? = nil,
        commonFilters: LangSmith.CustomChartSeriesFilters? = nil,
        markdown: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmithContracts3.V1.Charts.Reply.Update {
        try await self.contract.v1.charts.update(
            chartId: self.chartId,
            LangSmithContracts3.V1.Charts.Request.UpdateQuery(accessScope: accessScope),
            LangSmithContracts3.V1.Charts.Request.Update(
                title: title,
                description: description,
                index: index,
                chartType: chartType,
                series: series,
                sectionId: sectionId,
                metadata: metadata,
                commonFilters: commonFilters,
                markdown: markdown
            )
        )
    }

    public func delete(accessScope: LangSmithContracts3.V1.Charts.Request.DeleteQuery.AccessScope? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.charts.delete(chartId: self.chartId, LangSmithContracts3.V1.Charts.Request.DeleteQuery(accessScope: accessScope))
    }
}
