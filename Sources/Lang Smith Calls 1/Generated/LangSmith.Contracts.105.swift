public import Lang_Smith_Types

extension LangSmith {
    public struct Path: Sendable {
        package let contract: LangSmithContracts.API

        public init(_ api: LangSmithContracts.API) { contract = api }
    }
}

extension LangSmith.Path {
    public struct V1: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path {
    public var v1: LangSmith.Path.V1 { .init(contract: contract) }
}
