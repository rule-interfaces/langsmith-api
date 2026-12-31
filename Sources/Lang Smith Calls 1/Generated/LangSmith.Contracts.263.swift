public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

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
        accessScope: LangSmithContracts3.V1.Charts.Section.Request.GetQuery.AccessScope? = nil,
        timezone: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        stride: LangSmith.TimedeltaInput? = nil,
        omitData: Bool? = nil,
        groupBy: LangSmith.RunStatsGroupBy? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSection {
        try await self.contract.v1.charts.section.get(
            sectionId: self.sectionId,
            LangSmithContracts3.V1.Charts.Section.Request.GetQuery(accessScope: accessScope),
            LangSmithContracts3.V1.Charts.Section.Request.Get(timezone: timezone, startTime: startTime, endTime: endTime, stride: stride, omitData: omitData, groupBy: groupBy)
        )
    }

    public func update(
        accessScope: LangSmithContracts3.V1.Charts.Section.Request.UpdateQuery.AccessScope? = nil,
        title: String? = nil,
        description: String? = nil,
        index: Int64? = nil,
        layout: LangSmith.DashboardLayoutInput? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSectionResponse {
        try await self.contract.v1.charts.section.update(
            sectionId: self.sectionId,
            LangSmithContracts3.V1.Charts.Section.Request.UpdateQuery(accessScope: accessScope),
            LangSmithContracts3.V1.Charts.Section.Request.Update(title: title, description: description, index: index, layout: layout)
        )
    }

    public func delete(accessScope: LangSmithContracts3.V1.Charts.Section.Request.DeleteQuery.AccessScope? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.charts.section.delete(sectionId: self.sectionId, LangSmithContracts3.V1.Charts.Section.Request.DeleteQuery(accessScope: accessScope))
    }
}
