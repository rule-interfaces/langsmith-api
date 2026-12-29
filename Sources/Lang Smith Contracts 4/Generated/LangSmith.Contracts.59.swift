public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssuesAgent: IssuesAgent.Interface, Sendable {
        public protocol Interface {
            var overview: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Overview { get }
            var webhooks: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Webhooks { get }
            func get(sessionId: String) async throws(LangSmith.Failure) -> LangSmith.AgentIssuesAgent
            func create(sessionId: String, _ request: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Create) async throws(LangSmith.Failure) -> LangSmith.AgentIssuesAgent
            func update(sessionId: String, _ request: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Update) async throws(LangSmith.Failure) -> LangSmith.AgentIssuesAgent
            func delete(sessionId: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/sessions"
        \.sessionId
        "issues-agent"
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/sessions"
        \.sessionId
        "issues-agent"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/sessions"
        \.sessionId
        "issues-agent"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/sessions"
        \.sessionId
        "issues-agent"
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var analysisLevel: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Create.AnalysisLevel?
        public var autoOpenFixPr: Bool?
        public var contextHubRepoHandle: String?
        public var githubBaseBranch: String?
        public var githubRepoSubdir: String?
        public var githubRepoUrl: String?
        public var githubRepos: [LangSmith.AgentGithubRepoInput]?
        public var priorities: [String]?
        public var runFilter: String?
        public var userInstructions: String?

        public init(
            analysisLevel: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Create.AnalysisLevel? = nil,
            autoOpenFixPr: Bool? = nil,
            contextHubRepoHandle: String? = nil,
            githubBaseBranch: String? = nil,
            githubRepoSubdir: String? = nil,
            githubRepoUrl: String? = nil,
            githubRepos: [LangSmith.AgentGithubRepoInput]? = nil,
            priorities: [String]? = nil,
            runFilter: String? = nil,
            userInstructions: String? = nil
        ) {
            self.analysisLevel = analysisLevel
            self.autoOpenFixPr = autoOpenFixPr
            self.contextHubRepoHandle = contextHubRepoHandle
            self.githubBaseBranch = githubBaseBranch
            self.githubRepoSubdir = githubRepoSubdir
            self.githubRepoUrl = githubRepoUrl
            self.githubRepos = githubRepos
            self.priorities = priorities
            self.runFilter = runFilter
            self.userInstructions = userInstructions
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var agentOverviewAccepted: Bool?
        public var analysisLevel: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Update.AnalysisLevel?
        public var autoOpenFixPr: Bool?
        public var contextHubRepoHandle: String?
        public var cronEnabled: Bool?
        public var githubBaseBranch: String?
        public var githubRepoSubdir: String?
        public var githubRepoUrl: String?
        public var linearIntegration: LangSmith.AgentLinearIntegrationPatch?
        public var previewVerifyEnabled: Bool?
        public var previewVerifyNoTrigger: Bool?
        public var priorities: [String]?
        public var runFilter: String?
        public var sessionAgentOverviewRepoId: String?
        public var sessionLcuSpendLimitMonthly: String?
        public var targetAuth: LangSmith.AgentTargetAuthInput?
        public var userInstructions: String?
        public var validationDeploymentId: String?

        public init(
            agentOverviewAccepted: Bool? = nil,
            analysisLevel: LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Update.AnalysisLevel? = nil,
            autoOpenFixPr: Bool? = nil,
            contextHubRepoHandle: String? = nil,
            cronEnabled: Bool? = nil,
            githubBaseBranch: String? = nil,
            githubRepoSubdir: String? = nil,
            githubRepoUrl: String? = nil,
            linearIntegration: LangSmith.AgentLinearIntegrationPatch? = nil,
            previewVerifyEnabled: Bool? = nil,
            previewVerifyNoTrigger: Bool? = nil,
            priorities: [String]? = nil,
            runFilter: String? = nil,
            sessionAgentOverviewRepoId: String? = nil,
            sessionLcuSpendLimitMonthly: String? = nil,
            targetAuth: LangSmith.AgentTargetAuthInput? = nil,
            userInstructions: String? = nil,
            validationDeploymentId: String? = nil
        ) {
            self.agentOverviewAccepted = agentOverviewAccepted
            self.analysisLevel = analysisLevel
            self.autoOpenFixPr = autoOpenFixPr
            self.contextHubRepoHandle = contextHubRepoHandle
            self.cronEnabled = cronEnabled
            self.githubBaseBranch = githubBaseBranch
            self.githubRepoSubdir = githubRepoSubdir
            self.githubRepoUrl = githubRepoUrl
            self.linearIntegration = linearIntegration
            self.previewVerifyEnabled = previewVerifyEnabled
            self.previewVerifyNoTrigger = previewVerifyNoTrigger
            self.priorities = priorities
            self.runFilter = runFilter
            self.sessionAgentOverviewRepoId = sessionAgentOverviewRepoId
            self.sessionLcuSpendLimitMonthly = sessionLcuSpendLimitMonthly
            self.targetAuth = targetAuth
            self.userInstructions = userInstructions
            self.validationDeploymentId = validationDeploymentId
        }
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Create.AnalysisLevel {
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

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Create {
    public enum AnalysisLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case reduced
        case expanded
        case other(String)
    }
}

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Update.AnalysisLevel {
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

extension LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Request.Update {
    public enum AnalysisLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case reduced
        case expanded
        case other(String)
    }
}
