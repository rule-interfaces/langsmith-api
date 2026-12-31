public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_3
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
        accessScope: LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunctionQuery.AccessScope? = nil,
        sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSectionResponse {
        try await self.contract.v1.charts.section.clone(
            LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunctionQuery(accessScope: accessScope),
            LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunction(sectionId: sectionId, sessionId: sessionId)
        )
    }
}
