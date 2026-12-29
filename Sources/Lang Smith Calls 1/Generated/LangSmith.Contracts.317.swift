public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform {
    public struct AnnotationQueues: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var annotationQueues: LangSmith.Path.V1.Platform.AnnotationQueues { .init(contract: contract) }
}
