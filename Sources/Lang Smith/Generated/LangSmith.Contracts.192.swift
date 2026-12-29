public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandboxes.Box {
    public struct ServiceUrls: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
    }
}

extension LangSmith.Path.V2.Sandboxes.Box {
    public var serviceUrls: LangSmith.Path.V2.Sandboxes.Box.ServiceUrls { .init(contract: contract, name: name) }
}

extension LangSmith.Path.V2.Sandboxes.Box.ServiceUrls {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesServiceURLGrantListResponse {
        try await self.contract.v2.sandboxes.boxes.serviceUrls.list(name: self.name, LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.Request.ListQuery(pageSize: pageSize, cursor: cursor))
    }

    public func delete(port: Int64? = nil) async throws(LangSmith.Failure) {
        try await self.contract.v2.sandboxes.boxes.serviceUrls.delete(name: self.name, LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.Request.DeleteQuery(port: port))
    }
}
