public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationConfig: Hashable, Sendable, JSON.Coded {
        public var planTier: String?
        public var engineDefaultEnabled: Bool?
        public var engineLcuSpendLimitMonthly: Double?
        public var langsmithChatCustomerMonthlyLsuMax: Int64?
        public var maxIdentities: Int64?
        public var maxWorkspaces: Int64?
        public var codeEvaluatorExecutionBatchSize: Int64?
        public var messageViewBatchRateLimitPerSec: Int64?
        public var messageViewBatchRateLimitBurst: Int64?
        public var canUseRbac: Bool?
        public var canUseAbac: Bool?
        public var canUseAuditLogs: Bool?
        public var canUseTeams: Bool?
        public var canUsePerResourceGrants: Bool?
        public var canUseApprovals: Bool?
        public var canAddSeats: Bool?
        public var startupPlanApprovalDate: String?
        public var partnerPlanApprovalDate: String?
        public var premierPlanApprovalDate: String?
        public var canDisablePublicSharing: Bool?
        public var canUseLanggraphCloud: Bool?
        public var maxLanggraphCloudDeployments: Int64?
        public var maxFreeLanggraphCloudDeployments: Int64?
        public var freeDeploymentTtlDays: Int64?
        public var privateNetworkConnectionsEnabled: Bool?
        public var sandboxEnabled: Bool?
        public var sandboxRestrictedEgress: Bool?
        public var sandboxNestedVirtualization: Bool?
        public var maxSandboxes: Int64?
        public var maxSandboxCpu: String?
        public var maxSandboxMemory: String?
        public var maxSandboxCreatesPerSecond: Int64?
        public var maxSandboxCreateBurst: Int64?
        public var sandboxCreateRateLimits: [String: LangSmith.SandboxCreateRateLimit]?
        public var canUseSamlSso: Bool?
        public var canUseBulkExport: Bool?
        public var showUpdatedSidenav: Bool?
        public var showUpdatedResourceTags: Bool?
        public var kvDatasetMessageSupport: Bool?
        public var showPlaygroundPromptCanvas: Bool?
        public var allowCustomIframes: Bool?
        public var byocEnabled: Bool?
        public var byocExternalId: String?
        public var byocMaxDataPlanes: Int64?
        public var enableLanggraphPricing: Bool?
        public var enableThreadViewPlayground: Bool?
        public var useExactSearchForPrompts: Bool?
        public var langgraphDeployOwnCloudEnabled: Bool?
        public var promptOptimizationJobsEnabled: Bool?
        public var demoLgpNewGraphEnabled: Bool?
        public var datadogRumSessionSampleRate: Int64?
        public var langgraphRemoteReconcilerEnabled: Bool?
        public var langgraphEnterpriseEnabled: Bool?
        public var langsmithAlertsPocEnabled: Bool?
        public var tenantSkipTopkFacets: Bool?
        public var lgpTemplatesEnabled: Bool?
        public var enableAlignEvaluators: Bool?
        public var enableRunTreeStreaming: Bool?
        public var enableQueryingV2Endpoints: Bool?
        public var enableThreadsImprovements: Bool?
        public var maxPromptWebhooks: Int64?
        public var playgroundEvaluatorStrategy: String?
        public var canSetApiKeyMaxExpiry: Bool?
        public var canUseLlmAuthProxy: Bool?
        public var canRestrictBrowserSecrets: Bool?
        public var newRuleEvaluatorCreationVersion: Int64?
        public var enableLgpListenersPage: Bool?
        public var clioEnabled: Bool?
        public var enableMarkdownInTracing: Bool?
        public var enablePricingRedesign: Bool?
        public var arbitraryCostTrackingEnabled: Bool?
        public var langsmithDeploymentDistributedRuntimeEnabled: Bool?
        public var agentBuilderEnabled: Bool?
        public var fleetBuiltinModelsEnabled: Bool?
        public var fleetUserModelKeysRequired: Bool?
        public var modelsConnectViaLangsmithEnabled: Bool?
        public var devZeroDeploymentsEnabled: Bool?
        public var fleetLcuSpendLimitMonthly: Double?
        public var langchainProviderSpendLimitMonthly: Double?
        public var maxAgentBuilderAssistants: Int64?
        public var enableGranularUsageReporting: Bool?
        public var enableBurndownVsCommitView: Bool?
        public var maxAgentBuilderRuns: Int64?
        public var langsmithDeploymentDrEnabledDev: Bool?
        public var ipAllowlistEnabled: Bool?
        public var llmGatewayEnabled: Bool?
        public var tunedEvalsEnabled: Bool?
        public var gatewayPiiRedactionEnabled: Bool?
        public var managedDeepAgentsEnabled: Bool?
        public var lmtEnabled: Bool?
        public var lmtLsuSpendLimitMonthly: Double?
        public var isAnonymous: Bool?

        @inline(never)
        public init(
            planTier: String? = nil,
            engineDefaultEnabled: Bool? = nil,
            engineLcuSpendLimitMonthly: Double? = nil,
            langsmithChatCustomerMonthlyLsuMax: Int64? = nil,
            maxIdentities: Int64? = nil,
            maxWorkspaces: Int64? = nil,
            codeEvaluatorExecutionBatchSize: Int64? = nil,
            messageViewBatchRateLimitPerSec: Int64? = nil,
            messageViewBatchRateLimitBurst: Int64? = nil,
            canUseRbac: Bool? = nil,
            canUseAbac: Bool? = nil,
            canUseAuditLogs: Bool? = nil,
            canUseTeams: Bool? = nil,
            canUsePerResourceGrants: Bool? = nil,
            canUseApprovals: Bool? = nil,
            canAddSeats: Bool? = nil,
            startupPlanApprovalDate: String? = nil,
            partnerPlanApprovalDate: String? = nil,
            premierPlanApprovalDate: String? = nil,
            canDisablePublicSharing: Bool? = nil,
            canUseLanggraphCloud: Bool? = nil,
            maxLanggraphCloudDeployments: Int64? = nil,
            maxFreeLanggraphCloudDeployments: Int64? = nil,
            freeDeploymentTtlDays: Int64? = nil,
            privateNetworkConnectionsEnabled: Bool? = nil,
            sandboxEnabled: Bool? = nil,
            sandboxRestrictedEgress: Bool? = nil,
            sandboxNestedVirtualization: Bool? = nil,
            maxSandboxes: Int64? = nil,
            maxSandboxCpu: String? = nil,
            maxSandboxMemory: String? = nil,
            maxSandboxCreatesPerSecond: Int64? = nil,
            maxSandboxCreateBurst: Int64? = nil,
            sandboxCreateRateLimits: [String: LangSmith.SandboxCreateRateLimit]? = nil,
            canUseSamlSso: Bool? = nil,
            canUseBulkExport: Bool? = nil,
            showUpdatedSidenav: Bool? = nil,
            showUpdatedResourceTags: Bool? = nil,
            kvDatasetMessageSupport: Bool? = nil,
            showPlaygroundPromptCanvas: Bool? = nil,
            allowCustomIframes: Bool? = nil,
            byocEnabled: Bool? = nil,
            byocExternalId: String? = nil,
            byocMaxDataPlanes: Int64? = nil,
            enableLanggraphPricing: Bool? = nil,
            enableThreadViewPlayground: Bool? = nil,
            useExactSearchForPrompts: Bool? = nil,
            langgraphDeployOwnCloudEnabled: Bool? = nil,
            promptOptimizationJobsEnabled: Bool? = nil,
            demoLgpNewGraphEnabled: Bool? = nil,
            datadogRumSessionSampleRate: Int64? = nil,
            langgraphRemoteReconcilerEnabled: Bool? = nil,
            langgraphEnterpriseEnabled: Bool? = nil,
            langsmithAlertsPocEnabled: Bool? = nil,
            tenantSkipTopkFacets: Bool? = nil,
            lgpTemplatesEnabled: Bool? = nil,
            enableAlignEvaluators: Bool? = nil,
            enableRunTreeStreaming: Bool? = nil,
            enableQueryingV2Endpoints: Bool? = nil,
            enableThreadsImprovements: Bool? = nil,
            maxPromptWebhooks: Int64? = nil,
            playgroundEvaluatorStrategy: String? = nil,
            canSetApiKeyMaxExpiry: Bool? = nil,
            canUseLlmAuthProxy: Bool? = nil,
            canRestrictBrowserSecrets: Bool? = nil,
            newRuleEvaluatorCreationVersion: Int64? = nil,
            enableLgpListenersPage: Bool? = nil,
            clioEnabled: Bool? = nil,
            enableMarkdownInTracing: Bool? = nil,
            enablePricingRedesign: Bool? = nil,
            arbitraryCostTrackingEnabled: Bool? = nil,
            langsmithDeploymentDistributedRuntimeEnabled: Bool? = nil,
            agentBuilderEnabled: Bool? = nil,
            fleetBuiltinModelsEnabled: Bool? = nil,
            fleetUserModelKeysRequired: Bool? = nil,
            modelsConnectViaLangsmithEnabled: Bool? = nil,
            devZeroDeploymentsEnabled: Bool? = nil,
            fleetLcuSpendLimitMonthly: Double? = nil,
            langchainProviderSpendLimitMonthly: Double? = nil,
            maxAgentBuilderAssistants: Int64? = nil,
            enableGranularUsageReporting: Bool? = nil,
            enableBurndownVsCommitView: Bool? = nil,
            maxAgentBuilderRuns: Int64? = nil,
            langsmithDeploymentDrEnabledDev: Bool? = nil,
            ipAllowlistEnabled: Bool? = nil,
            llmGatewayEnabled: Bool? = nil,
            tunedEvalsEnabled: Bool? = nil,
            gatewayPiiRedactionEnabled: Bool? = nil,
            managedDeepAgentsEnabled: Bool? = nil,
            lmtEnabled: Bool? = nil,
            lmtLsuSpendLimitMonthly: Double? = nil,
            isAnonymous: Bool? = nil
        ) {
            self.planTier = planTier
            self.engineDefaultEnabled = engineDefaultEnabled
            self.engineLcuSpendLimitMonthly = engineLcuSpendLimitMonthly
            self.langsmithChatCustomerMonthlyLsuMax = langsmithChatCustomerMonthlyLsuMax
            self.maxIdentities = maxIdentities
            self.maxWorkspaces = maxWorkspaces
            self.codeEvaluatorExecutionBatchSize = codeEvaluatorExecutionBatchSize
            self.messageViewBatchRateLimitPerSec = messageViewBatchRateLimitPerSec
            self.messageViewBatchRateLimitBurst = messageViewBatchRateLimitBurst
            self.canUseRbac = canUseRbac
            self.canUseAbac = canUseAbac
            self.canUseAuditLogs = canUseAuditLogs
            self.canUseTeams = canUseTeams
            self.canUsePerResourceGrants = canUsePerResourceGrants
            self.canUseApprovals = canUseApprovals
            self.canAddSeats = canAddSeats
            self.startupPlanApprovalDate = startupPlanApprovalDate
            self.partnerPlanApprovalDate = partnerPlanApprovalDate
            self.premierPlanApprovalDate = premierPlanApprovalDate
            self.canDisablePublicSharing = canDisablePublicSharing
            self.canUseLanggraphCloud = canUseLanggraphCloud
            self.maxLanggraphCloudDeployments = maxLanggraphCloudDeployments
            self.maxFreeLanggraphCloudDeployments = maxFreeLanggraphCloudDeployments
            self.freeDeploymentTtlDays = freeDeploymentTtlDays
            self.privateNetworkConnectionsEnabled = privateNetworkConnectionsEnabled
            self.sandboxEnabled = sandboxEnabled
            self.sandboxRestrictedEgress = sandboxRestrictedEgress
            self.sandboxNestedVirtualization = sandboxNestedVirtualization
            self.maxSandboxes = maxSandboxes
            self.maxSandboxCpu = maxSandboxCpu
            self.maxSandboxMemory = maxSandboxMemory
            self.maxSandboxCreatesPerSecond = maxSandboxCreatesPerSecond
            self.maxSandboxCreateBurst = maxSandboxCreateBurst
            self.sandboxCreateRateLimits = sandboxCreateRateLimits
            self.canUseSamlSso = canUseSamlSso
            self.canUseBulkExport = canUseBulkExport
            self.showUpdatedSidenav = showUpdatedSidenav
            self.showUpdatedResourceTags = showUpdatedResourceTags
            self.kvDatasetMessageSupport = kvDatasetMessageSupport
            self.showPlaygroundPromptCanvas = showPlaygroundPromptCanvas
            self.allowCustomIframes = allowCustomIframes
            self.byocEnabled = byocEnabled
            self.byocExternalId = byocExternalId
            self.byocMaxDataPlanes = byocMaxDataPlanes
            self.enableLanggraphPricing = enableLanggraphPricing
            self.enableThreadViewPlayground = enableThreadViewPlayground
            self.useExactSearchForPrompts = useExactSearchForPrompts
            self.langgraphDeployOwnCloudEnabled = langgraphDeployOwnCloudEnabled
            self.promptOptimizationJobsEnabled = promptOptimizationJobsEnabled
            self.demoLgpNewGraphEnabled = demoLgpNewGraphEnabled
            self.datadogRumSessionSampleRate = datadogRumSessionSampleRate
            self.langgraphRemoteReconcilerEnabled = langgraphRemoteReconcilerEnabled
            self.langgraphEnterpriseEnabled = langgraphEnterpriseEnabled
            self.langsmithAlertsPocEnabled = langsmithAlertsPocEnabled
            self.tenantSkipTopkFacets = tenantSkipTopkFacets
            self.lgpTemplatesEnabled = lgpTemplatesEnabled
            self.enableAlignEvaluators = enableAlignEvaluators
            self.enableRunTreeStreaming = enableRunTreeStreaming
            self.enableQueryingV2Endpoints = enableQueryingV2Endpoints
            self.enableThreadsImprovements = enableThreadsImprovements
            self.maxPromptWebhooks = maxPromptWebhooks
            self.playgroundEvaluatorStrategy = playgroundEvaluatorStrategy
            self.canSetApiKeyMaxExpiry = canSetApiKeyMaxExpiry
            self.canUseLlmAuthProxy = canUseLlmAuthProxy
            self.canRestrictBrowserSecrets = canRestrictBrowserSecrets
            self.newRuleEvaluatorCreationVersion = newRuleEvaluatorCreationVersion
            self.enableLgpListenersPage = enableLgpListenersPage
            self.clioEnabled = clioEnabled
            self.enableMarkdownInTracing = enableMarkdownInTracing
            self.enablePricingRedesign = enablePricingRedesign
            self.arbitraryCostTrackingEnabled = arbitraryCostTrackingEnabled
            self.langsmithDeploymentDistributedRuntimeEnabled = langsmithDeploymentDistributedRuntimeEnabled
            self.agentBuilderEnabled = agentBuilderEnabled
            self.fleetBuiltinModelsEnabled = fleetBuiltinModelsEnabled
            self.fleetUserModelKeysRequired = fleetUserModelKeysRequired
            self.modelsConnectViaLangsmithEnabled = modelsConnectViaLangsmithEnabled
            self.devZeroDeploymentsEnabled = devZeroDeploymentsEnabled
            self.fleetLcuSpendLimitMonthly = fleetLcuSpendLimitMonthly
            self.langchainProviderSpendLimitMonthly = langchainProviderSpendLimitMonthly
            self.maxAgentBuilderAssistants = maxAgentBuilderAssistants
            self.enableGranularUsageReporting = enableGranularUsageReporting
            self.enableBurndownVsCommitView = enableBurndownVsCommitView
            self.maxAgentBuilderRuns = maxAgentBuilderRuns
            self.langsmithDeploymentDrEnabledDev = langsmithDeploymentDrEnabledDev
            self.ipAllowlistEnabled = ipAllowlistEnabled
            self.llmGatewayEnabled = llmGatewayEnabled
            self.tunedEvalsEnabled = tunedEvalsEnabled
            self.gatewayPiiRedactionEnabled = gatewayPiiRedactionEnabled
            self.managedDeepAgentsEnabled = managedDeepAgentsEnabled
            self.lmtEnabled = lmtEnabled
            self.lmtLsuSpendLimitMonthly = lmtLsuSpendLimitMonthly
            self.isAnonymous = isAnonymous
        }
    }
}
