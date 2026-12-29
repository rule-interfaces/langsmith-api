public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthzInternalConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [LangSmith.AuthzInternalCondition]?
        public var permission: LangSmith.AuthzInternalConditionGroup.Permission?
        public var resourceType: String?

        public init(conditions: [LangSmith.AuthzInternalCondition]? = nil, permission: LangSmith.AuthzInternalConditionGroup.Permission? = nil, resourceType: String? = nil) {
            self.conditions = conditions
            self.permission = permission
            self.resourceType = resourceType
        }
    }
}

extension LangSmith.AuthzInternalConditionGroup.Permission {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agent-auth-connections:create": .agentAuthConnectionsCreate
            case "agent-auth-connections:delete": .agentAuthConnectionsDelete
            case "agent-auth-connections:read": .agentAuthConnectionsRead
            case "agent-auth-connections:revoke": .agentAuthConnectionsRevoke
            case "agent-auth-connections:update": .agentAuthConnectionsUpdate
            case "agent-auth-credentials:use": .agentAuthCredentialsUse
            case "annotation-queues:create": .annotationQueuesCreate
            case "annotation-queues:delete": .annotationQueuesDelete
            case "annotation-queues:export": .annotationQueuesExport
            case "annotation-queues:read": .annotationQueuesRead
            case "annotation-queues:update": .annotationQueuesUpdate
            case "bulk-exports:manage": .bulkExportsManage
            case "bulk-exports:read": .bulkExportsRead
            case "charts:create": .chartsCreate
            case "charts:create-public-link": .chartsCreatePublicLink
            case "charts:delete": .chartsDelete
            case "charts:read": .chartsRead
            case "charts:update": .chartsUpdate
            case "custom-apps:create": .customAppsCreate
            case "custom-apps:delete": .customAppsDelete
            case "custom-apps:download": .customAppsDownload
            case "custom-apps:read": .customAppsRead
            case "custom-apps:update": .customAppsUpdate
            case "datasets:clone": .datasetsClone
            case "datasets:create": .datasetsCreate
            case "datasets:create-public-link": .datasetsCreatePublicLink
            case "datasets:delete": .datasetsDelete
            case "datasets:download": .datasetsDownload
            case "datasets:read": .datasetsRead
            case "datasets:share": .datasetsShare
            case "datasets:tag-on-create": .datasetsTagOnCreate
            case "datasets:update": .datasetsUpdate
            case "deployments:act-for-user": .deploymentsActForUser
            case "deployments:cancel-runs": .deploymentsCancelRuns
            case "deployments:create": .deploymentsCreate
            case "deployments:delete": .deploymentsDelete
            case "deployments:read": .deploymentsRead
            case "deployments:update": .deploymentsUpdate
            case "experiments:run": .experimentsRun
            case "feedback-configs:create": .feedbackConfigsCreate
            case "feedback-configs:delete": .feedbackConfigsDelete
            case "feedback-configs:manage-enforced": .feedbackConfigsManageEnforced
            case "feedback-configs:update": .feedbackConfigsUpdate
            case "feedback:create": .feedbackCreate
            case "feedback:delete": .feedbackDelete
            case "feedback:read": .feedbackRead
            case "feedback:update": .feedbackUpdate
            case "fleet-agents:create": .fleetAgentsCreate
            case "fleet-agents:delete": .fleetAgentsDelete
            case "fleet-agents:invoke": .fleetAgentsInvoke
            case "fleet-agents:manage": .fleetAgentsManage
            case "fleet-agents:read": .fleetAgentsRead
            case "fleet-agents:share": .fleetAgentsShare
            case "fleet-agents:share-with-workspace": .fleetAgentsShareWithWorkspace
            case "fleet-agents:update": .fleetAgentsUpdate
            case "fleet-skills:create": .fleetSkillsCreate
            case "fleet-skills:delete": .fleetSkillsDelete
            case "fleet-skills:read": .fleetSkillsRead
            case "fleet-skills:update": .fleetSkillsUpdate
            case "fleet:read-admin-config": .fleetReadAdminConfig
            case "fleet:write-admin-config": .fleetWriteAdminConfig
            case "functions:create": .functionsCreate
            case "functions:delete": .functionsDelete
            case "functions:update": .functionsUpdate
            case "gateway:invoke": .gatewayInvoke
            case "issues:create": .issuesCreate
            case "issues:delete": .issuesDelete
            case "issues:read": .issuesRead
            case "issues:update": .issuesUpdate
            case "mcp-servers:create": .mcpServersCreate
            case "mcp-servers:create-personal": .mcpServersCreatePersonal
            case "mcp-servers:delete": .mcpServersDelete
            case "mcp-servers:invoke": .mcpServersInvoke
            case "mcp-servers:manage": .mcpServersManage
            case "mcp-servers:read": .mcpServersRead
            case "mcp-servers:share": .mcpServersShare
            case "mcp-servers:update": .mcpServersUpdate
            case "model-price-map:create": .modelPriceMapCreate
            case "model-price-map:delete": .modelPriceMapDelete
            case "model-price-map:read": .modelPriceMapRead
            case "model-price-map:update": .modelPriceMapUpdate
            case "organization:access-control:manage": .organizationAccessControlManage
            case "organization:audit-logs:read": .organizationAuditLogsRead
            case "organization:authentication:manage": .organizationAuthenticationManage
            case "organization:billing:manage": .organizationBillingManage
            case "organization:billing:read": .organizationBillingRead
            case "organization:charts:manage": .organizationChartsManage
            case "organization:charts:read": .organizationChartsRead
            case "organization:engine:manage": .organizationEngineManage
            case "organization:engine:read": .organizationEngineRead
            case "organization:gateway:manage": .organizationGatewayManage
            case "organization:infrastructure:manage": .organizationInfrastructureManage
            case "organization:infrastructure:read": .organizationInfrastructureRead
            case "organization:installation-operations:manage": .organizationInstallationOperationsManage
            case "organization:installation-operations:read": .organizationInstallationOperationsRead
            case "organization:installation-usage:manage": .organizationInstallationUsageManage
            case "organization:integrations:manage": .organizationIntegrationsManage
            case "organization:integrations:read": .organizationIntegrationsRead
            case "organization:manage": .organizationManage
            case "organization:manage-model-configs": .organizationManageModelConfigs
            case "organization:manage-model-secrets": .organizationManageModelSecrets
            case "organization:members:manage": .organizationMembersManage
            case "organization:model-price-map:manage": .organizationModelPriceMapManage
            case "organization:model-price-map:read": .organizationModelPriceMapRead
            case "organization:pats:create": .organizationPatsCreate
            case "organization:pats:manage": .organizationPatsManage
            case "organization:pats:read": .organizationPatsRead
            case "organization:read": .organizationRead
            case "organization:read-metadata": .organizationReadMetadata
            case "organization:resources:share": .organizationResourcesShare
            case "organization:retention:manage": .organizationRetentionManage
            case "organization:scim-tokens:manage": .organizationScimTokensManage
            case "organization:security-policy:manage": .organizationSecurityPolicyManage
            case "organization:service-key:manage": .organizationServiceKeyManage
            case "organization:settings:manage": .organizationSettingsManage
            case "organization:usage-controls:manage": .organizationUsageControlsManage
            case "organization:workspaces:manage": .organizationWorkspacesManage
            case "projects:create": .projectsCreate
            case "projects:decrease-trace-tier": .projectsDecreaseTraceTier
            case "projects:delete": .projectsDelete
            case "projects:increase-trace-tier": .projectsIncreaseTraceTier
            case "projects:read": .projectsRead
            case "projects:tag-on-create": .projectsTagOnCreate
            case "projects:update": .projectsUpdate
            case "prompts:create": .promptsCreate
            case "prompts:delete": .promptsDelete
            case "prompts:make-public": .promptsMakePublic
            case "prompts:read": .promptsRead
            case "prompts:share": .promptsShare
            case "prompts:tag": .promptsTag
            case "prompts:tag-on-create": .promptsTagOnCreate
            case "prompts:update": .promptsUpdate
            case "rules:configure-retention": .rulesConfigureRetention
            case "rules:create": .rulesCreate
            case "rules:delete": .rulesDelete
            case "rules:read": .rulesRead
            case "rules:update": .rulesUpdate
            case "runs:create": .runsCreate
            case "runs:create-public-link": .runsCreatePublicLink
            case "runs:delete": .runsDelete
            case "runs:read": .runsRead
            case "runs:read-inputs": .runsReadInputs
            case "runs:read-outputs": .runsReadOutputs
            case "runs:read-stats": .runsReadStats
            case "runs:share": .runsShare
            case "sandboxes:create": .sandboxesCreate
            case "sandboxes:delete": .sandboxesDelete
            case "sandboxes:exec": .sandboxesExec
            case "sandboxes:read": .sandboxesRead
            case "sandboxes:tag-on-create": .sandboxesTagOnCreate
            case "sandboxes:update": .sandboxesUpdate
            case "skills:create": .skillsCreate
            case "skills:delete": .skillsDelete
            case "skills:manage": .skillsManage
            case "skills:read": .skillsRead
            case "skills:share": .skillsShare
            case "skills:share-with-workspace": .skillsShareWithWorkspace
            case "skills:update": .skillsUpdate
            case "snapshots:create": .snapshotsCreate
            case "snapshots:delete": .snapshotsDelete
            case "snapshots:update": .snapshotsUpdate
            case "tool-kits:create": .toolKitsCreate
            case "tool-kits:delete": .toolKitsDelete
            case "tool-kits:read": .toolKitsRead
            case "tool-kits:update": .toolKitsUpdate
            case "workspaces:access-control:assign-restricted": .workspacesAccessControlAssignRestricted
            case "workspaces:credentials:manage": .workspacesCredentialsManage
            case "workspaces:credentials:read-metadata": .workspacesCredentialsReadMetadata
            case "workspaces:credentials:use": .workspacesCredentialsUse
            case "workspaces:delete": .workspacesDelete
            case "workspaces:fleet-feedback:read-all": .workspacesFleetFeedbackReadAll
            case "workspaces:integrations:manage": .workspacesIntegrationsManage
            case "workspaces:integrations:read": .workspacesIntegrationsRead
            case "workspaces:manage": .workspacesManage
            case "workspaces:manage-keys": .workspacesManageKeys
            case "workspaces:manage-members": .workspacesManageMembers
            case "workspaces:manage-model-configs": .workspacesManageModelConfigs
            case "workspaces:manage-secrets": .workspacesManageSecrets
            case "workspaces:read": .workspacesRead
            case "workspaces:resource-tags:manage": .workspacesResourceTagsManage
            case "workspaces:resources:admin-all": .workspacesResourcesAdminAll
            case "workspaces:resources:read-metadata": .workspacesResourcesReadMetadata
            case "workspaces:retention:manage": .workspacesRetentionManage
            case "workspaces:sandbox-proxy-profiles:manage": .workspacesSandboxProxyProfilesManage
            case "workspaces:security-policy:manage": .workspacesSecurityPolicyManage
            case "workspaces:settings:manage": .workspacesSettingsManage
            case "workspaces:tracing-keys:create": .workspacesTracingKeysCreate
            case "workspaces:usage-controls:manage": .workspacesUsageControlsManage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentAuthConnectionsCreate: "agent-auth-connections:create"
        case .agentAuthConnectionsDelete: "agent-auth-connections:delete"
        case .agentAuthConnectionsRead: "agent-auth-connections:read"
        case .agentAuthConnectionsRevoke: "agent-auth-connections:revoke"
        case .agentAuthConnectionsUpdate: "agent-auth-connections:update"
        case .agentAuthCredentialsUse: "agent-auth-credentials:use"
        case .annotationQueuesCreate: "annotation-queues:create"
        case .annotationQueuesDelete: "annotation-queues:delete"
        case .annotationQueuesExport: "annotation-queues:export"
        case .annotationQueuesRead: "annotation-queues:read"
        case .annotationQueuesUpdate: "annotation-queues:update"
        case .bulkExportsManage: "bulk-exports:manage"
        case .bulkExportsRead: "bulk-exports:read"
        case .chartsCreate: "charts:create"
        case .chartsCreatePublicLink: "charts:create-public-link"
        case .chartsDelete: "charts:delete"
        case .chartsRead: "charts:read"
        case .chartsUpdate: "charts:update"
        case .customAppsCreate: "custom-apps:create"
        case .customAppsDelete: "custom-apps:delete"
        case .customAppsDownload: "custom-apps:download"
        case .customAppsRead: "custom-apps:read"
        case .customAppsUpdate: "custom-apps:update"
        case .datasetsClone: "datasets:clone"
        case .datasetsCreate: "datasets:create"
        case .datasetsCreatePublicLink: "datasets:create-public-link"
        case .datasetsDelete: "datasets:delete"
        case .datasetsDownload: "datasets:download"
        case .datasetsRead: "datasets:read"
        case .datasetsShare: "datasets:share"
        case .datasetsTagOnCreate: "datasets:tag-on-create"
        case .datasetsUpdate: "datasets:update"
        case .deploymentsActForUser: "deployments:act-for-user"
        case .deploymentsCancelRuns: "deployments:cancel-runs"
        case .deploymentsCreate: "deployments:create"
        case .deploymentsDelete: "deployments:delete"
        case .deploymentsRead: "deployments:read"
        case .deploymentsUpdate: "deployments:update"
        case .experimentsRun: "experiments:run"
        case .feedbackConfigsCreate: "feedback-configs:create"
        case .feedbackConfigsDelete: "feedback-configs:delete"
        case .feedbackConfigsManageEnforced: "feedback-configs:manage-enforced"
        case .feedbackConfigsUpdate: "feedback-configs:update"
        case .feedbackCreate: "feedback:create"
        case .feedbackDelete: "feedback:delete"
        case .feedbackRead: "feedback:read"
        case .feedbackUpdate: "feedback:update"
        case .fleetAgentsCreate: "fleet-agents:create"
        case .fleetAgentsDelete: "fleet-agents:delete"
        case .fleetAgentsInvoke: "fleet-agents:invoke"
        case .fleetAgentsManage: "fleet-agents:manage"
        case .fleetAgentsRead: "fleet-agents:read"
        case .fleetAgentsShare: "fleet-agents:share"
        case .fleetAgentsShareWithWorkspace: "fleet-agents:share-with-workspace"
        case .fleetAgentsUpdate: "fleet-agents:update"
        case .fleetSkillsCreate: "fleet-skills:create"
        case .fleetSkillsDelete: "fleet-skills:delete"
        case .fleetSkillsRead: "fleet-skills:read"
        case .fleetSkillsUpdate: "fleet-skills:update"
        case .fleetReadAdminConfig: "fleet:read-admin-config"
        case .fleetWriteAdminConfig: "fleet:write-admin-config"
        case .functionsCreate: "functions:create"
        case .functionsDelete: "functions:delete"
        case .functionsUpdate: "functions:update"
        case .gatewayInvoke: "gateway:invoke"
        case .issuesCreate: "issues:create"
        case .issuesDelete: "issues:delete"
        case .issuesRead: "issues:read"
        case .issuesUpdate: "issues:update"
        case .mcpServersCreate: "mcp-servers:create"
        case .mcpServersCreatePersonal: "mcp-servers:create-personal"
        case .mcpServersDelete: "mcp-servers:delete"
        case .mcpServersInvoke: "mcp-servers:invoke"
        case .mcpServersManage: "mcp-servers:manage"
        case .mcpServersRead: "mcp-servers:read"
        case .mcpServersShare: "mcp-servers:share"
        case .mcpServersUpdate: "mcp-servers:update"
        case .modelPriceMapCreate: "model-price-map:create"
        case .modelPriceMapDelete: "model-price-map:delete"
        case .modelPriceMapRead: "model-price-map:read"
        case .modelPriceMapUpdate: "model-price-map:update"
        case .organizationAccessControlManage: "organization:access-control:manage"
        case .organizationAuditLogsRead: "organization:audit-logs:read"
        case .organizationAuthenticationManage: "organization:authentication:manage"
        case .organizationBillingManage: "organization:billing:manage"
        case .organizationBillingRead: "organization:billing:read"
        case .organizationChartsManage: "organization:charts:manage"
        case .organizationChartsRead: "organization:charts:read"
        case .organizationEngineManage: "organization:engine:manage"
        case .organizationEngineRead: "organization:engine:read"
        case .organizationGatewayManage: "organization:gateway:manage"
        case .organizationInfrastructureManage: "organization:infrastructure:manage"
        case .organizationInfrastructureRead: "organization:infrastructure:read"
        case .organizationInstallationOperationsManage: "organization:installation-operations:manage"
        case .organizationInstallationOperationsRead: "organization:installation-operations:read"
        case .organizationInstallationUsageManage: "organization:installation-usage:manage"
        case .organizationIntegrationsManage: "organization:integrations:manage"
        case .organizationIntegrationsRead: "organization:integrations:read"
        case .organizationManage: "organization:manage"
        case .organizationManageModelConfigs: "organization:manage-model-configs"
        case .organizationManageModelSecrets: "organization:manage-model-secrets"
        case .organizationMembersManage: "organization:members:manage"
        case .organizationModelPriceMapManage: "organization:model-price-map:manage"
        case .organizationModelPriceMapRead: "organization:model-price-map:read"
        case .organizationPatsCreate: "organization:pats:create"
        case .organizationPatsManage: "organization:pats:manage"
        case .organizationPatsRead: "organization:pats:read"
        case .organizationRead: "organization:read"
        case .organizationReadMetadata: "organization:read-metadata"
        case .organizationResourcesShare: "organization:resources:share"
        case .organizationRetentionManage: "organization:retention:manage"
        case .organizationScimTokensManage: "organization:scim-tokens:manage"
        case .organizationSecurityPolicyManage: "organization:security-policy:manage"
        case .organizationServiceKeyManage: "organization:service-key:manage"
        case .organizationSettingsManage: "organization:settings:manage"
        case .organizationUsageControlsManage: "organization:usage-controls:manage"
        case .organizationWorkspacesManage: "organization:workspaces:manage"
        case .projectsCreate: "projects:create"
        case .projectsDecreaseTraceTier: "projects:decrease-trace-tier"
        case .projectsDelete: "projects:delete"
        case .projectsIncreaseTraceTier: "projects:increase-trace-tier"
        case .projectsRead: "projects:read"
        case .projectsTagOnCreate: "projects:tag-on-create"
        case .projectsUpdate: "projects:update"
        case .promptsCreate: "prompts:create"
        case .promptsDelete: "prompts:delete"
        case .promptsMakePublic: "prompts:make-public"
        case .promptsRead: "prompts:read"
        case .promptsShare: "prompts:share"
        case .promptsTag: "prompts:tag"
        case .promptsTagOnCreate: "prompts:tag-on-create"
        case .promptsUpdate: "prompts:update"
        case .rulesConfigureRetention: "rules:configure-retention"
        case .rulesCreate: "rules:create"
        case .rulesDelete: "rules:delete"
        case .rulesRead: "rules:read"
        case .rulesUpdate: "rules:update"
        case .runsCreate: "runs:create"
        case .runsCreatePublicLink: "runs:create-public-link"
        case .runsDelete: "runs:delete"
        case .runsRead: "runs:read"
        case .runsReadInputs: "runs:read-inputs"
        case .runsReadOutputs: "runs:read-outputs"
        case .runsReadStats: "runs:read-stats"
        case .runsShare: "runs:share"
        case .sandboxesCreate: "sandboxes:create"
        case .sandboxesDelete: "sandboxes:delete"
        case .sandboxesExec: "sandboxes:exec"
        case .sandboxesRead: "sandboxes:read"
        case .sandboxesTagOnCreate: "sandboxes:tag-on-create"
        case .sandboxesUpdate: "sandboxes:update"
        case .skillsCreate: "skills:create"
        case .skillsDelete: "skills:delete"
        case .skillsManage: "skills:manage"
        case .skillsRead: "skills:read"
        case .skillsShare: "skills:share"
        case .skillsShareWithWorkspace: "skills:share-with-workspace"
        case .skillsUpdate: "skills:update"
        case .snapshotsCreate: "snapshots:create"
        case .snapshotsDelete: "snapshots:delete"
        case .snapshotsUpdate: "snapshots:update"
        case .toolKitsCreate: "tool-kits:create"
        case .toolKitsDelete: "tool-kits:delete"
        case .toolKitsRead: "tool-kits:read"
        case .toolKitsUpdate: "tool-kits:update"
        case .workspacesAccessControlAssignRestricted: "workspaces:access-control:assign-restricted"
        case .workspacesCredentialsManage: "workspaces:credentials:manage"
        case .workspacesCredentialsReadMetadata: "workspaces:credentials:read-metadata"
        case .workspacesCredentialsUse: "workspaces:credentials:use"
        case .workspacesDelete: "workspaces:delete"
        case .workspacesFleetFeedbackReadAll: "workspaces:fleet-feedback:read-all"
        case .workspacesIntegrationsManage: "workspaces:integrations:manage"
        case .workspacesIntegrationsRead: "workspaces:integrations:read"
        case .workspacesManage: "workspaces:manage"
        case .workspacesManageKeys: "workspaces:manage-keys"
        case .workspacesManageMembers: "workspaces:manage-members"
        case .workspacesManageModelConfigs: "workspaces:manage-model-configs"
        case .workspacesManageSecrets: "workspaces:manage-secrets"
        case .workspacesRead: "workspaces:read"
        case .workspacesResourceTagsManage: "workspaces:resource-tags:manage"
        case .workspacesResourcesAdminAll: "workspaces:resources:admin-all"
        case .workspacesResourcesReadMetadata: "workspaces:resources:read-metadata"
        case .workspacesRetentionManage: "workspaces:retention:manage"
        case .workspacesSandboxProxyProfilesManage: "workspaces:sandbox-proxy-profiles:manage"
        case .workspacesSecurityPolicyManage: "workspaces:security-policy:manage"
        case .workspacesSettingsManage: "workspaces:settings:manage"
        case .workspacesTracingKeysCreate: "workspaces:tracing-keys:create"
        case .workspacesUsageControlsManage: "workspaces:usage-controls:manage"
        case .other(let value): value
        }
    }
}

extension LangSmith.AuthzInternalConditionGroup {
    public enum Permission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentAuthConnectionsCreate
        case agentAuthConnectionsDelete
        case agentAuthConnectionsRead
        case agentAuthConnectionsRevoke
        case agentAuthConnectionsUpdate
        case agentAuthCredentialsUse
        case annotationQueuesCreate
        case annotationQueuesDelete
        case annotationQueuesExport
        case annotationQueuesRead
        case annotationQueuesUpdate
        case bulkExportsManage
        case bulkExportsRead
        case chartsCreate
        case chartsCreatePublicLink
        case chartsDelete
        case chartsRead
        case chartsUpdate
        case customAppsCreate
        case customAppsDelete
        case customAppsDownload
        case customAppsRead
        case customAppsUpdate
        case datasetsClone
        case datasetsCreate
        case datasetsCreatePublicLink
        case datasetsDelete
        case datasetsDownload
        case datasetsRead
        case datasetsShare
        case datasetsTagOnCreate
        case datasetsUpdate
        case deploymentsActForUser
        case deploymentsCancelRuns
        case deploymentsCreate
        case deploymentsDelete
        case deploymentsRead
        case deploymentsUpdate
        case experimentsRun
        case feedbackConfigsCreate
        case feedbackConfigsDelete
        case feedbackConfigsManageEnforced
        case feedbackConfigsUpdate
        case feedbackCreate
        case feedbackDelete
        case feedbackRead
        case feedbackUpdate
        case fleetAgentsCreate
        case fleetAgentsDelete
        case fleetAgentsInvoke
        case fleetAgentsManage
        case fleetAgentsRead
        case fleetAgentsShare
        case fleetAgentsShareWithWorkspace
        case fleetAgentsUpdate
        case fleetSkillsCreate
        case fleetSkillsDelete
        case fleetSkillsRead
        case fleetSkillsUpdate
        case fleetReadAdminConfig
        case fleetWriteAdminConfig
        case functionsCreate
        case functionsDelete
        case functionsUpdate
        case gatewayInvoke
        case issuesCreate
        case issuesDelete
        case issuesRead
        case issuesUpdate
        case mcpServersCreate
        case mcpServersCreatePersonal
        case mcpServersDelete
        case mcpServersInvoke
        case mcpServersManage
        case mcpServersRead
        case mcpServersShare
        case mcpServersUpdate
        case modelPriceMapCreate
        case modelPriceMapDelete
        case modelPriceMapRead
        case modelPriceMapUpdate
        case organizationAccessControlManage
        case organizationAuditLogsRead
        case organizationAuthenticationManage
        case organizationBillingManage
        case organizationBillingRead
        case organizationChartsManage
        case organizationChartsRead
        case organizationEngineManage
        case organizationEngineRead
        case organizationGatewayManage
        case organizationInfrastructureManage
        case organizationInfrastructureRead
        case organizationInstallationOperationsManage
        case organizationInstallationOperationsRead
        case organizationInstallationUsageManage
        case organizationIntegrationsManage
        case organizationIntegrationsRead
        case organizationManage
        case organizationManageModelConfigs
        case organizationManageModelSecrets
        case organizationMembersManage
        case organizationModelPriceMapManage
        case organizationModelPriceMapRead
        case organizationPatsCreate
        case organizationPatsManage
        case organizationPatsRead
        case organizationRead
        case organizationReadMetadata
        case organizationResourcesShare
        case organizationRetentionManage
        case organizationScimTokensManage
        case organizationSecurityPolicyManage
        case organizationServiceKeyManage
        case organizationSettingsManage
        case organizationUsageControlsManage
        case organizationWorkspacesManage
        case projectsCreate
        case projectsDecreaseTraceTier
        case projectsDelete
        case projectsIncreaseTraceTier
        case projectsRead
        case projectsTagOnCreate
        case projectsUpdate
        case promptsCreate
        case promptsDelete
        case promptsMakePublic
        case promptsRead
        case promptsShare
        case promptsTag
        case promptsTagOnCreate
        case promptsUpdate
        case rulesConfigureRetention
        case rulesCreate
        case rulesDelete
        case rulesRead
        case rulesUpdate
        case runsCreate
        case runsCreatePublicLink
        case runsDelete
        case runsRead
        case runsReadInputs
        case runsReadOutputs
        case runsReadStats
        case runsShare
        case sandboxesCreate
        case sandboxesDelete
        case sandboxesExec
        case sandboxesRead
        case sandboxesTagOnCreate
        case sandboxesUpdate
        case skillsCreate
        case skillsDelete
        case skillsManage
        case skillsRead
        case skillsShare
        case skillsShareWithWorkspace
        case skillsUpdate
        case snapshotsCreate
        case snapshotsDelete
        case snapshotsUpdate
        case toolKitsCreate
        case toolKitsDelete
        case toolKitsRead
        case toolKitsUpdate
        case workspacesAccessControlAssignRestricted
        case workspacesCredentialsManage
        case workspacesCredentialsReadMetadata
        case workspacesCredentialsUse
        case workspacesDelete
        case workspacesFleetFeedbackReadAll
        case workspacesIntegrationsManage
        case workspacesIntegrationsRead
        case workspacesManage
        case workspacesManageKeys
        case workspacesManageMembers
        case workspacesManageModelConfigs
        case workspacesManageSecrets
        case workspacesRead
        case workspacesResourceTagsManage
        case workspacesResourcesAdminAll
        case workspacesResourcesReadMetadata
        case workspacesRetentionManage
        case workspacesSandboxProxyProfilesManage
        case workspacesSecurityPolicyManage
        case workspacesSettingsManage
        case workspacesTracingKeysCreate
        case workspacesUsageControlsManage
        case other(String)
    }
}
