public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct OrgCharts: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var orgCharts: LangSmith.Path.V1.OrgCharts { .init(contract: contract) }
}

extension LangSmith.Path.V1.OrgCharts {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgCharts.createOrgCharts() }
}
