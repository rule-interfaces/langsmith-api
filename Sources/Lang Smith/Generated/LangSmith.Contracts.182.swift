public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandboxes.Boxes {
    public struct BatchDelete: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Sandboxes.Boxes {
    public var batchDelete: LangSmith.Path.V2.Sandboxes.Boxes.BatchDelete { .init(contract: contract) }
}

extension LangSmith.Path.V2.Sandboxes.Boxes.BatchDelete {
    public func callAsFunction(names: [String]? = nil) async throws(LangSmith.Failure) -> LangSmith.SandboxesBatchDeleteResponse {
        try await self.contract.v2.sandboxes.boxes.batchDelete(LangSmithContracts.API.V2.Sandboxes.Boxes.BatchDelete.RequestValues.CallAsFunction(names: names))
    }
}
