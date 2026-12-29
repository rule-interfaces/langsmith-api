import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Workspaces.Current.Tags {
    public struct Resources: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current.Tags {
    public var resources: LangSmith.Path.V1.Workspaces.Current.Tags.Resources { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Tags.Resources {
    public func create(_ request: [LangSmith.ListTagsForResourceRequest]) async throws(LangSmith.Failure) -> [String: [LangSmith.TagKeyWithValuesAndTaggings]] {
        try await self.contract.v1.workspaces.current.tags.resources.create(request)
    }
}
