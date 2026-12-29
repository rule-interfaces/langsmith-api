public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandbox {
    public struct Activity: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
        package let activityId: String
    }
}

extension LangSmith.Path.V2.Sandbox {
    public func activity(_ activityId: String) -> LangSmith.Path.V2.Sandbox.Activity { .init(contract: contract, sandboxId: sandboxId, activityId: activityId) }
}

extension LangSmith.Path.V2.Sandbox.Activity {
    public func get() async throws(LangSmith.Failure) -> LangSmith.SandboxapiNetworkActivity {
        try await self.contract.v2.sandboxes.networkLogs.get(sandboxId: self.sandboxId, activityId: self.activityId)
    }
}
