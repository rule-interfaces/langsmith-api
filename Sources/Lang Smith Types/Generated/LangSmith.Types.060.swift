public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesIssue: Hashable, Sendable, JSON.Coded {
        public var actions: JSON?
        public var autoResolutionEvidence: JSON?
        public var autoResolutionState: String?
        public var createdAt: String?
        public var description: String?
        public var evidence: LangSmith.IssuesEvidence?
        public var firstSeenAt: String?
        public var fixBranch: String?
        public var fixDispatchedAt: String?
        public var fixPrNumber: Int64?
        public var fixPrompt: String?
        public var fixVerification: LangSmith.IssuesIssueFixVerification?
        public var fixes: [LangSmith.IssuesFix]?
        public var id: String?
        public var lastSeenAt: String?
        public var linearContext: LangSmith.IssuesLinearContext?
        public var linearSync: LangSmith.IssuesLinearSync?
        public var name: String?
        public var proposedContextFixes: [JSON]?
        public var proposedExamples: [JSON]?
        public var proposedFix: String?
        public var proposedPromptFixes: [JSON]?
        public var recurrencesSinceWatching: Int64?
        public var sessionId: String?
        public var severity: Int64?
        public var status: LangSmith.IssuesIssue.Status?
        public var tags: [String]?
        public var tenantId: String?
        public var traces: JSON?
        public var type: LangSmith.IssuesIssue.TypeValue?
        public var updatedAt: String?
        public var validationResult: LangSmith.IssuesIssueValidationResult?
        public var watchingSince: String?

        @inline(never)
        public init(
            actions: JSON? = nil,
            autoResolutionEvidence: JSON? = nil,
            autoResolutionState: String? = nil,
            createdAt: String? = nil,
            description: String? = nil,
            evidence: LangSmith.IssuesEvidence? = nil,
            firstSeenAt: String? = nil,
            fixBranch: String? = nil,
            fixDispatchedAt: String? = nil,
            fixPrNumber: Int64? = nil,
            fixPrompt: String? = nil,
            fixVerification: LangSmith.IssuesIssueFixVerification? = nil,
            fixes: [LangSmith.IssuesFix]? = nil,
            id: String? = nil,
            lastSeenAt: String? = nil,
            linearContext: LangSmith.IssuesLinearContext? = nil,
            linearSync: LangSmith.IssuesLinearSync? = nil,
            name: String? = nil,
            proposedContextFixes: [JSON]? = nil,
            proposedExamples: [JSON]? = nil,
            proposedFix: String? = nil,
            proposedPromptFixes: [JSON]? = nil,
            recurrencesSinceWatching: Int64? = nil,
            sessionId: String? = nil,
            severity: Int64? = nil,
            status: LangSmith.IssuesIssue.Status? = nil,
            tags: [String]? = nil,
            tenantId: String? = nil,
            traces: JSON? = nil,
            type: LangSmith.IssuesIssue.TypeValue? = nil,
            updatedAt: String? = nil,
            validationResult: LangSmith.IssuesIssueValidationResult? = nil,
            watchingSince: String? = nil
        ) {
            self.actions = actions
            self.autoResolutionEvidence = autoResolutionEvidence
            self.autoResolutionState = autoResolutionState
            self.createdAt = createdAt
            self.description = description
            self.evidence = evidence
            self.firstSeenAt = firstSeenAt
            self.fixBranch = fixBranch
            self.fixDispatchedAt = fixDispatchedAt
            self.fixPrNumber = fixPrNumber
            self.fixPrompt = fixPrompt
            self.fixVerification = fixVerification
            self.fixes = fixes
            self.id = id
            self.lastSeenAt = lastSeenAt
            self.linearContext = linearContext
            self.linearSync = linearSync
            self.name = name
            self.proposedContextFixes = proposedContextFixes
            self.proposedExamples = proposedExamples
            self.proposedFix = proposedFix
            self.proposedPromptFixes = proposedPromptFixes
            self.recurrencesSinceWatching = recurrencesSinceWatching
            self.sessionId = sessionId
            self.severity = severity
            self.status = status
            self.tags = tags
            self.tenantId = tenantId
            self.traces = traces
            self.type = type
            self.updatedAt = updatedAt
            self.validationResult = validationResult
            self.watchingSince = watchingSince
        }
    }
}

extension LangSmith.IssuesIssue.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "fixing": .fixing
            case "watching": .watching
            case "completed": .completed
            case "ignored": .ignored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .fixing: "fixing"
        case .watching: "watching"
        case .completed: "completed"
        case .ignored: "ignored"
        case .other(let value): value
        }
    }
}

extension LangSmith.IssuesIssue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "actionable": .actionable
            case "finding": .finding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actionable: "actionable"
        case .finding: "finding"
        case .other(let value): value
        }
    }
}

extension LangSmith.IssuesIssue {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case fixing
        case watching
        case completed
        case ignored
        case other(String)
    }
}

extension LangSmith.IssuesIssue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actionable
        case finding
        case other(String)
    }
}
