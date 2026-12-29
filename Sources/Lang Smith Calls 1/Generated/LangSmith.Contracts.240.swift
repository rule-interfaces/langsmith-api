public import Lang_Smith_Types

extension LangSmith.Path.V1.AnnotationQueues {
    public struct Status: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.AnnotationQueues {
    public var status: LangSmith.Path.V1.AnnotationQueues.Status { .init(contract: contract) }
}
