public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.OrgCharts {
    public struct Create: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.OrgCharts {
    public var create: LangSmith.Path.V1.OrgCharts.Create { .init(contract: contract) }
}

extension LangSmith.Path.V1.OrgCharts.Create {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgCharts.create.create() }
}
