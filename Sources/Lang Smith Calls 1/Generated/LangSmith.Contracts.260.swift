public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Charts.Section {
    public struct Clone: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Charts.Section {
    public var clone: LangSmith.Path.V1.Charts.Section.Clone { .init(contract: contract) }
}

extension LangSmith.Path.V1.Charts.Section.Clone {
    public func callAsFunction(
        _ query: LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunctionQuery,
        _ request: LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunction
    ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSectionResponse {
        try await self.contract.v1.charts.section.clone(query, request)
    }
}
