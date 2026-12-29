public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct OrgChart: Sendable {
        package let contract: LangSmithContracts.API
        package let chartId: String
    }
}

extension LangSmith.Path.V1 {
    public func orgChart(_ chartId: String) -> LangSmith.Path.V1.OrgChart { .init(contract: contract, chartId: chartId) }
}

extension LangSmith.Path.V1.OrgChart {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgCharts.get(chartId: self.chartId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgCharts.update(chartId: self.chartId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgCharts.delete(chartId: self.chartId) }
}
