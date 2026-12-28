public import LangSmith_Types

extension LangSmith.Path.V1.Platform.AnnotationQueues {
    public struct Items: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.AnnotationQueues {
    public var items: LangSmith.Path.V1.Platform.AnnotationQueues.Items { .init(contract: contract) }
}
