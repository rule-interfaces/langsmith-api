public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V2 {
    public struct CustomApp: Sendable {
        package let contract: LangSmithContracts.API
        package let customAppId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2 {
    public func customApp(_ customAppId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V2.CustomApp { .init(contract: contract, customAppId: customAppId) }
}

extension LangSmith.Path.V2.CustomApp {
    public func get(includeFiles: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.CustomappsCustomApp {
        try await self.contract.v2.customApps.get(customAppId: self.customAppId, LangSmithContracts.API.V2.CustomApps.Request.GetQuery(includeFiles: includeFiles))
    }

    public func update(entrypoint: String? = nil, files: [String: String]? = nil, name: String? = nil, sourceArchive: String? = nil) async throws(LangSmith.Failure) -> LangSmith.CustomappsCustomApp {
        try await self.contract.v2.customApps.update(
            customAppId: self.customAppId,
            LangSmithContracts.API.V2.CustomApps.Request.Update(entrypoint: entrypoint, files: files, name: name, sourceArchive: sourceArchive)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v2.customApps.delete(customAppId: self.customAppId) }
}
