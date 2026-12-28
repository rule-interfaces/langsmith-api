public import JSON
import LangSmith_Contracts_1
public import LangSmith_Types

extension LangSmith.Path.V1.Orgs.Current {
    public struct SetDefaultSsoProvision: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var setDefaultSsoProvision: LangSmith.Path.V1.Orgs.Current.SetDefaultSsoProvision { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.SetDefaultSsoProvision {
    public func callAsFunction() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgs.current.setDefaultSsoProvision() }
}
