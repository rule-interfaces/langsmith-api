public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Fleet {
    public struct Usage: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Fleet {
    public var usage: LangSmith.Path.V1.Fleet.Usage { .init(contract: contract) }
}
