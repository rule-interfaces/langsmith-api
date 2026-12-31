public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Platform.Queue.Item {
    public struct Finals: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: String
        package let itemId: String
    }
}

extension LangSmith.Path.V1.Platform.Queue.Item {
    public var finals: LangSmith.Path.V1.Platform.Queue.Item.Finals { .init(contract: contract, queueId: queueId, itemId: itemId) }
}
