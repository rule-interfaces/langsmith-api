public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolvedAnnotationQueueRun: Hashable, Sendable, JSON.Coded {
        public var section: LangSmith.ResolvedAnnotationQueueRun.Section
        public var position: Int64

        public init(section: LangSmith.ResolvedAnnotationQueueRun.Section, position: Int64) {
            self.section = section
            self.position = position
        }
    }
}

extension LangSmith.ResolvedAnnotationQueueRun.Section {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "needs_my_review": .needsMyReview
            case "needs_others_review": .needsOthersReview
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .needsMyReview: "needs_my_review"
        case .needsOthersReview: "needs_others_review"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension LangSmith.ResolvedAnnotationQueueRun {
    public enum Section: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case needsMyReview
        case needsOthersReview
        case completed
        case other(String)
    }
}
