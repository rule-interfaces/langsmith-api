public import Lang_Smith_Calls_1

extension LangSmith.Path.V2 {
    public struct Thread: Sendable {
        package let contract: LangSmithContracts.API
        package let threadId: String
    }
}

extension LangSmith.Path.V2 {
    public func thread(_ threadId: String) -> LangSmith.Path.V2.Thread { .init(contract: contract, threadId: threadId) }
}
