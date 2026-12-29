public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V2 {
    public struct CustomApps: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var customApps: LangSmith.Path.V2.CustomApps { .init(contract: contract) }
}

extension LangSmith.Path.V2.CustomApps {
    public func list(
        pageSize: Int64? = nil,
        cursor: String? = nil,
        contextType: LangSmithContracts.API.V2.CustomApps.Request.ListQuery.ContextType? = nil,
        tagValueId: [String]? = nil,
        includeUndeployed: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CustomappsListCustomAppsResponse {
        try await self.contract.v2.customApps.list(
            LangSmithContracts.API.V2.CustomApps.Request.ListQuery(pageSize: pageSize, cursor: cursor, contextType: contextType, tagValueId: tagValueId, includeUndeployed: includeUndeployed)
        )
    }

    public func create(
        entrypoint: String,
        files: [String: String],
        name: String,
        contextType: LangSmithContracts.API.V2.CustomApps.Request.Create.ContextType? = nil,
        sourceArchive: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CustomappsCustomApp {
        try await self.contract.v2.customApps.create(
            LangSmithContracts.API.V2.CustomApps.Request.Create(entrypoint: entrypoint, files: files, name: name, contextType: contextType, sourceArchive: sourceArchive)
        ).body
    }

    public func createReply(
        entrypoint: String,
        files: [String: String],
        name: String,
        contextType: LangSmithContracts.API.V2.CustomApps.Request.Create.ContextType? = nil,
        sourceArchive: String? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.CustomApps.Reply.CreateHeaders, LangSmith.CustomappsCustomApp> {
        try await self.contract.v2.customApps.create(
            LangSmithContracts.API.V2.CustomApps.Request.Create(entrypoint: entrypoint, files: files, name: name, contextType: contextType, sourceArchive: sourceArchive)
        )
    }
}
