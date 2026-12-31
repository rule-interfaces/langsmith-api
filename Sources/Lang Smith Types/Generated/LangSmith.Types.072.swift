public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TracerSessionIssuesAgentWebhooksIssuesAgentWebhook: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var destinationType: LangSmith.TracerSessionIssuesAgentWebhooksIssuesAgentWebhook.DestinationType?
        public var eventTypes: [String]?
        public var hasJiraToken: Bool?
        public var hasSigningSecret: Bool?
        public var hasUnreadableCredentials: Bool?
        public var headerNames: [String]?
        public var headers: [String: String]?
        public var id: String?
        public var issueStatuses: [String]?
        public var organizationId: String?
        public var sessionId: String?
        public var severityThreshold: Int64?
        public var signingSecret: String?
        public var slackChannelId: String?
        public var slackHandoff: LangSmith.WebhooksSlackHandoffResponse?
        public var slackTeamId: String?
        public var tenantId: String?
        public var updatedAt: String?
        public var url: String?
        public var urlDisplay: String?

        public init(
            createdAt: String? = nil,
            destinationType: LangSmith.TracerSessionIssuesAgentWebhooksIssuesAgentWebhook.DestinationType? = nil,
            eventTypes: [String]? = nil,
            hasJiraToken: Bool? = nil,
            hasSigningSecret: Bool? = nil,
            hasUnreadableCredentials: Bool? = nil,
            headerNames: [String]? = nil,
            headers: [String: String]? = nil,
            id: String? = nil,
            issueStatuses: [String]? = nil,
            organizationId: String? = nil,
            sessionId: String? = nil,
            severityThreshold: Int64? = nil,
            signingSecret: String? = nil,
            slackChannelId: String? = nil,
            slackHandoff: LangSmith.WebhooksSlackHandoffResponse? = nil,
            slackTeamId: String? = nil,
            tenantId: String? = nil,
            updatedAt: String? = nil,
            url: String? = nil,
            urlDisplay: String? = nil
        ) {
            self.createdAt = createdAt
            self.destinationType = destinationType
            self.eventTypes = eventTypes
            self.hasJiraToken = hasJiraToken
            self.hasSigningSecret = hasSigningSecret
            self.hasUnreadableCredentials = hasUnreadableCredentials
            self.headerNames = headerNames
            self.headers = headers
            self.id = id
            self.issueStatuses = issueStatuses
            self.organizationId = organizationId
            self.sessionId = sessionId
            self.severityThreshold = severityThreshold
            self.signingSecret = signingSecret
            self.slackChannelId = slackChannelId
            self.slackHandoff = slackHandoff
            self.slackTeamId = slackTeamId
            self.tenantId = tenantId
            self.updatedAt = updatedAt
            self.url = url
            self.urlDisplay = urlDisplay
        }
    }
}

extension LangSmith.TracerSessionIssuesAgentWebhooksIssuesAgentWebhook.DestinationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "webhook": .webhook
            case "jira": .jira
            case "slack": .slack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .webhook: "webhook"
        case .jira: "jira"
        case .slack: "slack"
        case .other(let value): value
        }
    }
}

extension LangSmith.TracerSessionIssuesAgentWebhooksIssuesAgentWebhook {
    public enum DestinationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case webhook
        case jira
        case slack
        case other(String)
    }
}
