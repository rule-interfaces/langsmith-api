public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Platform.Tools {
    public struct Id: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Tools {
    public var id: LangSmith.Path.V1.Platform.Tools.Id { .init(contract: contract) }
}
