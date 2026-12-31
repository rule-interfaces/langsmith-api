public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationqueuesAnnotationQueueItemInput: Hashable, Sendable, JSON.Coded {
        public var itemType: LangSmith.AnnotationqueuesAnnotationQueueItemInput.ItemType?
        public var projectId: String?
        public var runId: String?
        public var sessionId: String?
        public var sourceProposedExampleId: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var threadId: String?

        public init(
            itemType: LangSmith.AnnotationqueuesAnnotationQueueItemInput.ItemType? = nil,
            projectId: String? = nil,
            runId: String? = nil,
            sessionId: String? = nil,
            sourceProposedExampleId: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            threadId: String? = nil
        ) {
            self.itemType = itemType
            self.projectId = projectId
            self.runId = runId
            self.sessionId = sessionId
            self.sourceProposedExampleId = sourceProposedExampleId
            self.startTime = startTime
            self.threadId = threadId
        }
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueItemInput.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUN": .run
            case "THREAD": .thread
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .run: "RUN"
        case .thread: "THREAD"
        case .other(let value): value
        }
    }
}

extension LangSmith.AnnotationqueuesAnnotationQueueItemInput {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case run
        case thread
        case other(String)
    }
}
