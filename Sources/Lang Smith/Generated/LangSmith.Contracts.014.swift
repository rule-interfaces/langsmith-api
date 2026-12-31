public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Platform {
    public struct Queue: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: String
    }
}

extension LangSmith.Path.V1.Platform {
    public func queue(_ queueId: String) -> LangSmith.Path.V1.Platform.Queue { .init(contract: contract, queueId: queueId) }
}
