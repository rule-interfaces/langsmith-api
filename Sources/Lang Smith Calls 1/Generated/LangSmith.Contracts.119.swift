public import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Workspaces.Current {
    public struct Tags: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current {
    public var tags: LangSmith.Path.V1.Workspaces.Current.Tags { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Tags {
    public func list(resourceType: LangSmithContracts1.V1.Workspaces.Current.Tags.Request.ListQuery.ResourceType? = nil) async throws(LangSmith.Failure) -> [LangSmith.TagKeyWithValues] {
        try await self.contract.v1.workspaces.current.tags.list(LangSmithContracts1.V1.Workspaces.Current.Tags.Request.ListQuery(resourceType: resourceType))
    }
}
