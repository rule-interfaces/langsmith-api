public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaggingsByResourceType: Hashable, Sendable, JSON.Coded {
        public var agents: [LangSmith.Resource]?
        public var alerts: [LangSmith.Resource]?
        public var customApps: [LangSmith.Resource]?
        public var dashboards: [LangSmith.Resource]?
        public var datasets: [LangSmith.Resource]?
        public var deployments: [LangSmith.Resource]?
        public var experiments: [LangSmith.Resource]?
        public var fleetIntegrations: [LangSmith.Resource]?
        public var mcpServers: [LangSmith.Resource]?
        public var projects: [LangSmith.Resource]?
        public var prompts: [LangSmith.Resource]?
        public var queues: [LangSmith.Resource]?
        public var sandboxes: [LangSmith.Resource]?
        public var skills: [LangSmith.Resource]?
        public var snapshotNames: [LangSmith.Resource]?

        public init(
            agents: [LangSmith.Resource]? = nil,
            alerts: [LangSmith.Resource]? = nil,
            customApps: [LangSmith.Resource]? = nil,
            dashboards: [LangSmith.Resource]? = nil,
            datasets: [LangSmith.Resource]? = nil,
            deployments: [LangSmith.Resource]? = nil,
            experiments: [LangSmith.Resource]? = nil,
            fleetIntegrations: [LangSmith.Resource]? = nil,
            mcpServers: [LangSmith.Resource]? = nil,
            projects: [LangSmith.Resource]? = nil,
            prompts: [LangSmith.Resource]? = nil,
            queues: [LangSmith.Resource]? = nil,
            sandboxes: [LangSmith.Resource]? = nil,
            skills: [LangSmith.Resource]? = nil,
            snapshotNames: [LangSmith.Resource]? = nil
        ) {
            self.agents = agents
            self.alerts = alerts
            self.customApps = customApps
            self.dashboards = dashboards
            self.datasets = datasets
            self.deployments = deployments
            self.experiments = experiments
            self.fleetIntegrations = fleetIntegrations
            self.mcpServers = mcpServers
            self.projects = projects
            self.prompts = prompts
            self.queues = queues
            self.sandboxes = sandboxes
            self.skills = skills
            self.snapshotNames = snapshotNames
        }
    }
}
