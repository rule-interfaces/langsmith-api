public import Coder
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Charts {
    public struct SectionStep: Sendable {
        package let contract: LangSmithContracts.API
        package let sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Charts {
    public func section(_ sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Charts.SectionStep { .init(contract: contract, sectionId: sectionId) }
}

extension LangSmith.Path.V1.Charts.SectionStep {
    public func get(
        _ query: LangSmithContracts3.V1.Charts.Section.Request.GetQuery,
        _ request: LangSmithContracts3.V1.Charts.Section.Request.Get
    ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSection {
        try await self.contract.v1.charts.section.get(sectionId: self.sectionId, query, request)
    }

    public func update(
        _ query: LangSmithContracts3.V1.Charts.Section.Request.UpdateQuery,
        _ request: LangSmithContracts3.V1.Charts.Section.Request.Update
    ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSectionResponse {
        try await self.contract.v1.charts.section.update(sectionId: self.sectionId, query, request)
    }

    public func delete(accessScope: LangSmithContracts3.V1.Charts.Section.Request.DeleteQuery.AccessScope? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.charts.section.delete(sectionId: self.sectionId, LangSmithContracts3.V1.Charts.Section.Request.DeleteQuery(accessScope: accessScope))
    }
}
