public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.OrgCharts {
    public struct Preview: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.OrgCharts {
    public var preview: LangSmith.Path.V1.OrgCharts.Preview { .init(contract: contract) }
}

extension LangSmith.Path.V1.OrgCharts.Preview {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgCharts.preview() }
}
