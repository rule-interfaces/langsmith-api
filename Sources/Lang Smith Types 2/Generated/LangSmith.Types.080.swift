import Coder_Macros
public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentIssuesAgent: Hashable, Sendable, JSON.Coded {
        public var agentOverviewAccepted: Bool?
        public var analysisLevel: LangSmith.AgentIssuesAgent.AnalysisLevel?
        public var autoOpenFixPr: Bool?
        public var contextHubRepoHandle: String?
        public var createdAt: String?
        public var cronEnabled: Bool?
        public var cronSchedule: String?
        public var engineVersion: String?
        public var githubBaseBranch: String?
        public var githubRepoSubdir: String?
        public var githubRepoUrl: String?
        public var githubRepos: [LangSmith.AgentGithubRepo]?
        public var id: String?
        public var issueCount: Int64?
        public var latestRunId: String?
        public var latestThreadId: String?
        public var linearAvailable: Bool?
        public var linearIntegration: LangSmith.AgentLinearIntegration?
        public var linearSyncHealth: LangSmith.AgentLinearSyncHealth?
        public var previewVerifyEnabled: Bool?
        public var previewVerifyNoTrigger: Bool?
        public var priorities: [String]?
        public var runFilter: String?
        public var selectedTraceCount: Int64?
        @Named("selected_trace_count_last_14_days")
        public var selectedTraceCountLast14Days: Int64?
        @Named("selected_trace_count_last_7_days")
        public var selectedTraceCountLast7Days: Int64?
        public var sessionAgentOverviewRepoId: String?
        public var sessionId: String?
        public var sessionLcuSpendLimitMonthly: String?
        public var sessionName: String?
        public var targetAuth: LangSmith.AgentTargetAuthStatus?
        public var tenantId: String?
        public var tenantName: String?
        public var updatedAt: String?
        public var userInstructions: String?
        public var validationDeploymentId: String?

        @inline(never)
        public init(
            agentOverviewAccepted: Bool? = nil,
            analysisLevel: LangSmith.AgentIssuesAgent.AnalysisLevel? = nil,
            autoOpenFixPr: Bool? = nil,
            contextHubRepoHandle: String? = nil,
            createdAt: String? = nil,
            cronEnabled: Bool? = nil,
            cronSchedule: String? = nil,
            engineVersion: String? = nil,
            githubBaseBranch: String? = nil,
            githubRepoSubdir: String? = nil,
            githubRepoUrl: String? = nil,
            githubRepos: [LangSmith.AgentGithubRepo]? = nil,
            id: String? = nil,
            issueCount: Int64? = nil,
            latestRunId: String? = nil,
            latestThreadId: String? = nil,
            linearAvailable: Bool? = nil,
            linearIntegration: LangSmith.AgentLinearIntegration? = nil,
            linearSyncHealth: LangSmith.AgentLinearSyncHealth? = nil,
            previewVerifyEnabled: Bool? = nil,
            previewVerifyNoTrigger: Bool? = nil,
            priorities: [String]? = nil,
            runFilter: String? = nil,
            selectedTraceCount: Int64? = nil,
            selectedTraceCountLast14Days: Int64? = nil,
            selectedTraceCountLast7Days: Int64? = nil,
            sessionAgentOverviewRepoId: String? = nil,
            sessionId: String? = nil,
            sessionLcuSpendLimitMonthly: String? = nil,
            sessionName: String? = nil,
            targetAuth: LangSmith.AgentTargetAuthStatus? = nil,
            tenantId: String? = nil,
            tenantName: String? = nil,
            updatedAt: String? = nil,
            userInstructions: String? = nil,
            validationDeploymentId: String? = nil
        ) {
            self.agentOverviewAccepted = agentOverviewAccepted
            self.analysisLevel = analysisLevel
            self.autoOpenFixPr = autoOpenFixPr
            self.contextHubRepoHandle = contextHubRepoHandle
            self.createdAt = createdAt
            self.cronEnabled = cronEnabled
            self.cronSchedule = cronSchedule
            self.engineVersion = engineVersion
            self.githubBaseBranch = githubBaseBranch
            self.githubRepoSubdir = githubRepoSubdir
            self.githubRepoUrl = githubRepoUrl
            self.githubRepos = githubRepos
            self.id = id
            self.issueCount = issueCount
            self.latestRunId = latestRunId
            self.latestThreadId = latestThreadId
            self.linearAvailable = linearAvailable
            self.linearIntegration = linearIntegration
            self.linearSyncHealth = linearSyncHealth
            self.previewVerifyEnabled = previewVerifyEnabled
            self.previewVerifyNoTrigger = previewVerifyNoTrigger
            self.priorities = priorities
            self.runFilter = runFilter
            self.selectedTraceCount = selectedTraceCount
            self.selectedTraceCountLast14Days = selectedTraceCountLast14Days
            self.selectedTraceCountLast7Days = selectedTraceCountLast7Days
            self.sessionAgentOverviewRepoId = sessionAgentOverviewRepoId
            self.sessionId = sessionId
            self.sessionLcuSpendLimitMonthly = sessionLcuSpendLimitMonthly
            self.sessionName = sessionName
            self.targetAuth = targetAuth
            self.tenantId = tenantId
            self.tenantName = tenantName
            self.updatedAt = updatedAt
            self.userInstructions = userInstructions
            self.validationDeploymentId = validationDeploymentId
        }
    }
}

extension LangSmith.AgentIssuesAgent.AnalysisLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "reduced": .reduced
            case "expanded": .expanded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .reduced: "reduced"
        case .expanded: "expanded"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentIssuesAgent {
    public enum AnalysisLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case reduced
        case expanded
        case other(String)
    }
}
