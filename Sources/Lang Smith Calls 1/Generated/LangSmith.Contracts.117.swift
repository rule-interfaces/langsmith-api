import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Workspaces.Current {
    public struct TagKeys: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current {
    public var tagKeys: LangSmith.Path.V1.Workspaces.Current.TagKeys { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.TagKeys {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.TagKey] { try await self.contract.v1.workspaces.current.tagKeys.list() }

    public func create(key: String, description: String? = nil) async throws(LangSmith.Failure) -> LangSmith.TagKey {
        try await self.contract.v1.workspaces.current.tagKeys.create(LangSmithContracts1.V1.Workspaces.Current.TagKeys.Request.Create(key: key, description: description))
    }
}
