import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Ops.Backfills {
    public struct Restart: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Ops.Backfills {
    public var restart: LangSmith.Path.V1.Platform.Ops.Backfills.Restart { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Ops.Backfills.Restart {
    public func callAsFunction(backfillName: String? = nil) async throws(LangSmith.Failure) -> [String: String] {
        try await self.contract.v1.platform.ops.backfills.restart(LangSmithContracts4.V1.Platform.Ops.Backfills.Restart.RequestValues.CallAsFunction(backfillName: backfillName))
    }
}
