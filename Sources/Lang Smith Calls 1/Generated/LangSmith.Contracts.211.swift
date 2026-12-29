import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Runs {
    public struct Batch: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs {
    public var batch: LangSmith.Path.V1.Runs.Batch { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Batch {
    public func create(patch: [LangSmith.RunsRun]? = nil, post: [LangSmith.RunsRun]? = nil) async throws(LangSmith.Failure) -> [String: String] {
        try await self.contract.v1.runs.batch.create(LangSmithContracts2.V1.Runs.Batch.Request.Create(patch: patch, post: post))
    }
}
