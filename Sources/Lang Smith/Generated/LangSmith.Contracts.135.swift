public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types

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
        _ query: LangSmithContracts3.V1.Charts.Request.GetQuery,
        _ request: LangSmithContracts3.V1.Charts.Request.Get
    ) async throws(LangSmith.Failure) -> LangSmithContracts3.V1.Charts.Reply.Get {
        try await self.contract.v1.charts.get(chartId: self.chartId, query, request)
    }

    public func update(
        _ query: LangSmithContracts3.V1.Charts.Request.UpdateQuery,
        _ request: LangSmithContracts3.V1.Charts.Request.Update
    ) async throws(LangSmith.Failure) -> LangSmithContracts3.V1.Charts.Reply.Update {
        try await self.contract.v1.charts.update(chartId: self.chartId, query, request)
    }

    public func delete(accessScope: LangSmithContracts3.V1.Charts.Request.DeleteQuery.AccessScope? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.charts.delete(chartId: self.chartId, LangSmithContracts3.V1.Charts.Request.DeleteQuery(accessScope: accessScope))
    }
}
