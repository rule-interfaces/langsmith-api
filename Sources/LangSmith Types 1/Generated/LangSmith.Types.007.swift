public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterView: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var displayName: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var duration: String?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filterString: String?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var syntaxVersion: Int64?
        public var threadFilterString: String?
        public var traceFilterString: String?
        public var treeFilterString: String?
        public var type: LangSmith.FilterView.TypeValue?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            displayName: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            duration: String? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterString: String? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            syntaxVersion: Int64? = nil,
            threadFilterString: String? = nil,
            traceFilterString: String? = nil,
            treeFilterString: String? = nil,
            type: LangSmith.FilterView.TypeValue? = nil
        ) {
            self.createdAt = createdAt
            self.displayName = displayName
            self.id = id
            self.updatedAt = updatedAt
            self.description = description
            self.duration = duration
            self.endTime = endTime
            self.filterString = filterString
            self.sessionId = sessionId
            self.startTime = startTime
            self.syntaxVersion = syntaxVersion
            self.threadFilterString = threadFilterString
            self.traceFilterString = traceFilterString
            self.treeFilterString = treeFilterString
            self.type = type
        }
    }
}

extension LangSmith.FilterView.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "runs": .runs
            case "threads": .threads
            case "single_run": .singleRun
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runs: "runs"
        case .threads: "threads"
        case .singleRun: "single_run"
        case .other(let value): value
        }
    }
}

extension LangSmith.FilterView {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runs
        case threads
        case singleRun
        case other(String)
    }
}
