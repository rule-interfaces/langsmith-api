public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnnotationQueues: AnnotationQueues.Interface, Sendable {
        public protocol Interface {
            var items: LangSmithContracts4.V1.Platform.AnnotationQueues.Items { get }
            var reviewers: LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.AnnotationQueues: HTTP.Interface {}
