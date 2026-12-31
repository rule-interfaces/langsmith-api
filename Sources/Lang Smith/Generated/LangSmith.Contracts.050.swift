public import Lang_Smith_Calls_1

extension LangSmith.Path.V1 {
    public struct Fleet: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var fleet: LangSmith.Path.V1.Fleet { .init(contract: contract) }
}
