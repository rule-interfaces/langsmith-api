public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationQueueRunAdd: Hashable, Sendable, JSON.Coded {
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var parentRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var traceTier: LangSmith.AnnotationQueueRunAdd.TraceTier?

        public init(
            runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            parentRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            traceTier: LangSmith.AnnotationQueueRunAdd.TraceTier? = nil
        ) {
            self.runId = runId
            self.startTime = startTime
            self.sessionId = sessionId
            self.traceId = traceId
            self.parentRunId = parentRunId
            self.traceTier = traceTier
        }
    }
}

extension LangSmith.AnnotationQueueRunAdd.TraceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "longlived": .longlived
            case "shortlived": .shortlived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .longlived: "longlived"
        case .shortlived: "shortlived"
        case .other(let value): value
        }
    }
}

extension LangSmith.AnnotationQueueRunAdd {
    public enum TraceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longlived
        case shortlived
        case other(String)
    }
}
