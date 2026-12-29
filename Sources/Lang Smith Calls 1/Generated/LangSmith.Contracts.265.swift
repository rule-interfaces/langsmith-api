public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.OrgCharts {
    public struct Section: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.OrgCharts {
    public var section: LangSmith.Path.V1.OrgCharts.Section { .init(contract: contract) }
}

extension LangSmith.Path.V1.OrgCharts.Section {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgCharts.section.get() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgCharts.section.create() }
}
