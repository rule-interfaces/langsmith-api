public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Charts {
    public struct Section: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Charts {
    public var section: LangSmith.Path.V1.Charts.Section { .init(contract: contract) }
}

extension LangSmith.Path.V1.Charts.Section {
    public func list(
        accessScope: LangSmithContracts3.V1.Charts.Section.Request.ListQuery.AccessScope? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        titleContains: String? = nil,
        ids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        sortBy: String? = nil,
        sortByDesc: Bool? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.CustomChartsSectionResponse] {
        try await self.contract.v1.charts.section.list(
            LangSmithContracts3.V1.Charts.Section.Request.ListQuery(
                accessScope: accessScope,
                limit: limit,
                offset: offset,
                titleContains: titleContains,
                ids: ids,
                sortBy: sortBy,
                sortByDesc: sortByDesc,
                tagValueId: tagValueId
            )
        )
    }

    public func create(
        title: String,
        accessScope: LangSmithContracts3.V1.Charts.Section.Request.CreateQuery.AccessScope? = nil,
        description: String? = nil,
        index: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSectionResponse {
        try await self.contract.v1.charts.section.create(
            LangSmithContracts3.V1.Charts.Section.Request.CreateQuery(accessScope: accessScope),
            LangSmithContracts3.V1.Charts.Section.Request.Create(title: title, description: description, index: index)
        )
    }
}
