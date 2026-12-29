import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public struct Info: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Orgs.Current {
    public var info: LangSmith.Path.V1.Platform.Orgs.Current.Info { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Orgs.Current.Info {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OrgsOrganizationInfo { try await self.contract.v1.platform.orgs.current.info.get() }
}
