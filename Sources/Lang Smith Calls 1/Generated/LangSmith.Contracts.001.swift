public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Lang_Smith_Contracts_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Contracts_3
public import Lang_Smith_Contracts_4

extension LangSmithContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var info: LangSmithContracts1.V1.Info { get }
            var sessions: LangSmithContracts1.V1.Sessions { get }
            var workspaces: LangSmithContracts1.V1.Workspaces { get }
            var auditLogs: LangSmithContracts1.V1.AuditLogs { get }
            var ttlSettings: LangSmithContracts1.V1.TtlSettings { get }
            var orgs: LangSmithContracts1.V1.Orgs { get }
            var examples: LangSmithContracts2.V1.Examples { get }
            var datasets: LangSmithContracts2.V1.Datasets { get }
            var runs: LangSmithContracts2.V1.Runs { get }
            var feedback: LangSmithContracts2.V1.Feedback { get }
            var `public`: LangSmithContracts2.V1.Public { get }
            var annotationQueues: LangSmithContracts2.V1.AnnotationQueues { get }
            var ace: LangSmithContracts2.V1.Ace { get }
            var bulkExports: LangSmithContracts3.V1.BulkExports { get }
            var feedbackConfigs: LangSmithContracts3.V1.FeedbackConfigs { get }
            var modelPriceMap: LangSmithContracts3.V1.ModelPriceMap { get }
            var prompts: LangSmithContracts3.V1.Prompts { get }
            var promptWebhooks: LangSmithContracts3.V1.PromptWebhooks { get }
            var playgroundSettings: LangSmithContracts3.V1.PlaygroundSettings { get }
            var charts: LangSmithContracts3.V1.Charts { get }
            var orgCharts: LangSmithContracts3.V1.OrgCharts { get }
            var mcp: LangSmithContracts3.V1.Mcp { get }
            var login: LangSmithContracts3.V1.Login { get }
            var sso: LangSmithContracts3.V1.Sso { get }
            var apiKey: LangSmithContracts3.V1.ApiKey { get }
            var tenants: LangSmithContracts3.V1.Tenants { get }
            var me: LangSmithContracts3.V1.Me { get }
            var serviceAccounts: LangSmithContracts3.V1.ServiceAccounts { get }
            var usageLimits: LangSmithContracts3.V1.UsageLimits { get }
            var settings: LangSmithContracts3.V1.Settings { get }
            var repos: LangSmithContracts3.V1.Repos { get }
            var likes: LangSmithContracts3.V1.Likes { get }
            var comments: LangSmithContracts3.V1.Comments { get }
            var agents: LangSmithContracts3.V1.Agents { get }
            var commits: LangSmithContracts3.V1.Commits { get }
            var hub: LangSmithContracts3.V1.Hub { get }
            var platform: LangSmithContracts4.V1.Platform { get }
            var agentBuilder: LangSmithContracts4.V1.AgentBuilder { get }
            var fleet: LangSmithContracts4.V1.Fleet { get }
        }
    }
}

extension LangSmithContracts.API.V1: HTTP.Interface {}

extension LangSmithContracts.API.V1 {
    public typealias Info = LangSmithContracts1.V1.Info
}

extension LangSmithContracts.API.V1 {
    public typealias Sessions = LangSmithContracts1.V1.Sessions
}

extension LangSmithContracts.API.V1 {
    public typealias Workspaces = LangSmithContracts1.V1.Workspaces
}

extension LangSmithContracts.API.V1 {
    public typealias AuditLogs = LangSmithContracts1.V1.AuditLogs
}

extension LangSmithContracts.API.V1 {
    public typealias TtlSettings = LangSmithContracts1.V1.TtlSettings
}

extension LangSmithContracts.API.V1 {
    public typealias Orgs = LangSmithContracts1.V1.Orgs
}

extension LangSmithContracts.API.V1 {
    public typealias Examples = LangSmithContracts2.V1.Examples
}

extension LangSmithContracts.API.V1 {
    public typealias Datasets = LangSmithContracts2.V1.Datasets
}

extension LangSmithContracts.API.V1 {
    public typealias Runs = LangSmithContracts2.V1.Runs
}

extension LangSmithContracts.API.V1 {
    public typealias Feedback = LangSmithContracts2.V1.Feedback
}

extension LangSmithContracts.API.V1 {
    public typealias Public = LangSmithContracts2.V1.Public
}

extension LangSmithContracts.API.V1 {
    public typealias AnnotationQueues = LangSmithContracts2.V1.AnnotationQueues
}

extension LangSmithContracts.API.V1 {
    public typealias Ace = LangSmithContracts2.V1.Ace
}

extension LangSmithContracts.API.V1 {
    public typealias BulkExports = LangSmithContracts3.V1.BulkExports
}

extension LangSmithContracts.API.V1 {
    public typealias FeedbackConfigs = LangSmithContracts3.V1.FeedbackConfigs
}

extension LangSmithContracts.API.V1 {
    public typealias ModelPriceMap = LangSmithContracts3.V1.ModelPriceMap
}

extension LangSmithContracts.API.V1 {
    public typealias Prompts = LangSmithContracts3.V1.Prompts
}

extension LangSmithContracts.API.V1 {
    public typealias PromptWebhooks = LangSmithContracts3.V1.PromptWebhooks
}

extension LangSmithContracts.API.V1 {
    public typealias PlaygroundSettings = LangSmithContracts3.V1.PlaygroundSettings
}

extension LangSmithContracts.API.V1 {
    public typealias Charts = LangSmithContracts3.V1.Charts
}

extension LangSmithContracts.API.V1 {
    public typealias OrgCharts = LangSmithContracts3.V1.OrgCharts
}

extension LangSmithContracts.API.V1 {
    public typealias Mcp = LangSmithContracts3.V1.Mcp
}

extension LangSmithContracts.API.V1 {
    public typealias Login = LangSmithContracts3.V1.Login
}

extension LangSmithContracts.API.V1 {
    public typealias Sso = LangSmithContracts3.V1.Sso
}

extension LangSmithContracts.API.V1 {
    public typealias ApiKey = LangSmithContracts3.V1.ApiKey
}

extension LangSmithContracts.API.V1 {
    public typealias Tenants = LangSmithContracts3.V1.Tenants
}

extension LangSmithContracts.API.V1 {
    public typealias Me = LangSmithContracts3.V1.Me
}

extension LangSmithContracts.API.V1 {
    public typealias ServiceAccounts = LangSmithContracts3.V1.ServiceAccounts
}

extension LangSmithContracts.API.V1 {
    public typealias UsageLimits = LangSmithContracts3.V1.UsageLimits
}

extension LangSmithContracts.API.V1 {
    public typealias Settings = LangSmithContracts3.V1.Settings
}

extension LangSmithContracts.API.V1 {
    public typealias Repos = LangSmithContracts3.V1.Repos
}

extension LangSmithContracts.API.V1 {
    public typealias Likes = LangSmithContracts3.V1.Likes
}

extension LangSmithContracts.API.V1 {
    public typealias Comments = LangSmithContracts3.V1.Comments
}

extension LangSmithContracts.API.V1 {
    public typealias Agents = LangSmithContracts3.V1.Agents
}

extension LangSmithContracts.API.V1 {
    public typealias Commits = LangSmithContracts3.V1.Commits
}

extension LangSmithContracts.API.V1 {
    public typealias Hub = LangSmithContracts3.V1.Hub
}

extension LangSmithContracts.API.V1 {
    public typealias Platform = LangSmithContracts4.V1.Platform
}

extension LangSmithContracts.API.V1 {
    public typealias AgentBuilder = LangSmithContracts4.V1.AgentBuilder
}

extension LangSmithContracts.API.V1 {
    public typealias Fleet = LangSmithContracts4.V1.Fleet
}
