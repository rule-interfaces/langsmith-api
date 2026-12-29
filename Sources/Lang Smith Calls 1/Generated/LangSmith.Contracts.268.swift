public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.OrgCharts {
    public struct SectionStep: Sendable {
        package let contract: LangSmithContracts.API
        package let sectionId: String
    }
}

extension LangSmith.Path.V1.OrgCharts {
    public func section(_ sectionId: String) -> LangSmith.Path.V1.OrgCharts.SectionStep { .init(contract: contract, sectionId: sectionId) }
}

extension LangSmith.Path.V1.OrgCharts.SectionStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgCharts.section.get(sectionId: self.sectionId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgCharts.section.update(sectionId: self.sectionId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgCharts.section.delete(sectionId: self.sectionId) }
}
