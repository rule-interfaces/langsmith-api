public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthnOrganizationConfig: Hashable, Sendable, JSON.Coded {
        public var agentBuilderEnabled: Bool?
        public var allowCustomIframes: Bool?
        public var arbitraryCostTrackingEnabled: Bool?
        public var byocEnabled: Bool?
        public var byocExternalId: String?
        public var byocMaxDataPlanes: Int64?
        public var canAddSeats: Bool?
        public var canDisablePublicSharing: Bool?
        public var canRestrictBrowserSecrets: Bool?
        public var canSetApiKeyMaxExpiry: Bool?
        public var canUseAbac: Bool?
        public var canUseAuditLogs: Bool?
        public var canUseBulkExport: Bool?
        public var canUseLanggraphCloud: Bool?
        public var canUseLlmAuthProxy: Bool?
        public var canUseRbac: Bool?
        public var canUseSamlSso: Bool?
        public var clioEnabled: Bool?
        public var codeEvaluatorExecutionBatchSize: Int64?
        public var datadogRumSessionSampleRate: Int64?
        public var demoLgpNewGraphEnabled: Bool?
        public var devZeroDeploymentsEnabled: Bool?
        public var enableAlignEvaluators: Bool?
        public var enableBurndownVsCommitView: Bool?
        public var enableGranularUsageReporting: Bool?
        public var enableLanggraphPricing: Bool?
        public var enableLgpListenersPage: Bool?
        public var enableMarkdownInTracing: Bool?
        public var enablePricingRedesign: Bool?
        public var enableQueryingV2Endpoints: Bool?
        public var enableRunTreeStreaming: Bool?
        public var enableThreadViewPlayground: Bool?
        public var enableThreadsImprovements: Bool?
        public var engineDefaultEnabled: Bool?
        public var engineLcuSpendLimitMonthly: Double?
        public var extendedTraceRetentionDisabled: Bool?
        public var fleetBuiltinModelsEnabled: Bool?
        public var fleetLcuSpendLimitMonthly: Double?
        public var fleetUserModelKeysRequired: Bool?
        public var freeDeploymentTtlDays: Int64?
        public var gatewayPiiRedactionEnabled: Bool?
        public var ipAllowlistEnabled: Bool?
        public var isAnonymous: Bool?
        public var kvDatasetMessageSupport: Bool?
        public var langchainProviderSpendLimitMonthly: Double?
        public var langgraphDeployOwnCloudEnabled: Bool?
        public var langgraphEnterpriseEnabled: Bool?
        public var langgraphRemoteReconcilerEnabled: Bool?
        public var langsmithAlertsPocEnabled: Bool?
        public var langsmithChatCustomerMonthlyLsuMax: Int64?
        public var langsmithDeploymentDistributedRuntimeEnabled: Bool?
        public var langsmithDeploymentDrEnabledDev: Bool?
        public var lgpTemplatesEnabled: Bool?
        public var llmGatewayEnabled: Bool?
        public var lmtEnabled: Bool?
        public var lmtLsuSpendLimitMonthly: Double?
        public var maxAgentBuilderAssistants: Int64?
        public var maxAgentBuilderRuns: Int64?
        public var maxFreeLanggraphCloudDeployments: Int64?
        public var maxIdentities: Int64?
        public var maxLanggraphCloudDeployments: Int64?
        public var maxPromptWebhooks: Int64?
        public var maxSandboxCpu: String?
        public var maxSandboxCreateBurst: Int64?
        public var maxSandboxCreatesPerSecond: Int64?
        public var maxSandboxMemory: String?
        public var maxSandboxes: Int64?
        public var maxWorkspaces: Int64?
        public var messageViewBatchRateLimitBurst: Int64?
        public var messageViewBatchRateLimitPerSec: Int64?
        public var modelsConnectViaLangsmithEnabled: Bool?
        public var newRuleEvaluatorCreationVersion: Int64?
        public var planTier: String?
        public var playgroundEvaluatorStrategy: String?
        public var premierPlanApprovalDate: String?
        public var privateNetworkConnectionsEnabled: Bool?
        public var promptOptimizationJobsEnabled: Bool?
        public var sandboxCreateRateLimits: [String: LangSmith.AuthnSandboxCreateRateLimit]?
        public var sandboxEnabled: Bool?
        public var sandboxNestedVirtualization: Bool?
        public var sandboxRestrictedEgress: Bool?
        public var showPlaygroundPromptCanvas: Bool?
        public var showUpdatedResourceTags: Bool?
        public var showUpdatedSidenav: Bool?
        public var startupPlanApprovalDate: String?
        public var tenantSkipTopkFacets: Bool?
        public var tunedEvalsEnabled: Bool?
        public var useExactSearchForPrompts: Bool?

        @inline(never)
        public init(
            agentBuilderEnabled: Bool? = nil,
            allowCustomIframes: Bool? = nil,
            arbitraryCostTrackingEnabled: Bool? = nil,
            byocEnabled: Bool? = nil,
            byocExternalId: String? = nil,
            byocMaxDataPlanes: Int64? = nil,
            canAddSeats: Bool? = nil,
            canDisablePublicSharing: Bool? = nil,
            canRestrictBrowserSecrets: Bool? = nil,
            canSetApiKeyMaxExpiry: Bool? = nil,
            canUseAbac: Bool? = nil,
            canUseAuditLogs: Bool? = nil,
            canUseBulkExport: Bool? = nil,
            canUseLanggraphCloud: Bool? = nil,
            canUseLlmAuthProxy: Bool? = nil,
            canUseRbac: Bool? = nil,
            canUseSamlSso: Bool? = nil,
            clioEnabled: Bool? = nil,
            codeEvaluatorExecutionBatchSize: Int64? = nil,
            datadogRumSessionSampleRate: Int64? = nil,
            demoLgpNewGraphEnabled: Bool? = nil,
            devZeroDeploymentsEnabled: Bool? = nil,
            enableAlignEvaluators: Bool? = nil,
            enableBurndownVsCommitView: Bool? = nil,
            enableGranularUsageReporting: Bool? = nil,
            enableLanggraphPricing: Bool? = nil,
            enableLgpListenersPage: Bool? = nil,
            enableMarkdownInTracing: Bool? = nil,
            enablePricingRedesign: Bool? = nil,
            enableQueryingV2Endpoints: Bool? = nil,
            enableRunTreeStreaming: Bool? = nil,
            enableThreadViewPlayground: Bool? = nil,
            enableThreadsImprovements: Bool? = nil,
            engineDefaultEnabled: Bool? = nil,
            engineLcuSpendLimitMonthly: Double? = nil,
            extendedTraceRetentionDisabled: Bool? = nil,
            fleetBuiltinModelsEnabled: Bool? = nil,
            fleetLcuSpendLimitMonthly: Double? = nil,
            fleetUserModelKeysRequired: Bool? = nil,
            freeDeploymentTtlDays: Int64? = nil,
            gatewayPiiRedactionEnabled: Bool? = nil,
            ipAllowlistEnabled: Bool? = nil,
            isAnonymous: Bool? = nil,
            kvDatasetMessageSupport: Bool? = nil,
            langchainProviderSpendLimitMonthly: Double? = nil,
            langgraphDeployOwnCloudEnabled: Bool? = nil,
            langgraphEnterpriseEnabled: Bool? = nil,
            langgraphRemoteReconcilerEnabled: Bool? = nil,
            langsmithAlertsPocEnabled: Bool? = nil,
            langsmithChatCustomerMonthlyLsuMax: Int64? = nil,
            langsmithDeploymentDistributedRuntimeEnabled: Bool? = nil,
            langsmithDeploymentDrEnabledDev: Bool? = nil,
            lgpTemplatesEnabled: Bool? = nil,
            llmGatewayEnabled: Bool? = nil,
            lmtEnabled: Bool? = nil,
            lmtLsuSpendLimitMonthly: Double? = nil,
            maxAgentBuilderAssistants: Int64? = nil,
            maxAgentBuilderRuns: Int64? = nil,
            maxFreeLanggraphCloudDeployments: Int64? = nil,
            maxIdentities: Int64? = nil,
            maxLanggraphCloudDeployments: Int64? = nil,
            maxPromptWebhooks: Int64? = nil,
            maxSandboxCpu: String? = nil,
            maxSandboxCreateBurst: Int64? = nil,
            maxSandboxCreatesPerSecond: Int64? = nil,
            maxSandboxMemory: String? = nil,
            maxSandboxes: Int64? = nil,
            maxWorkspaces: Int64? = nil,
            messageViewBatchRateLimitBurst: Int64? = nil,
            messageViewBatchRateLimitPerSec: Int64? = nil,
            modelsConnectViaLangsmithEnabled: Bool? = nil,
            newRuleEvaluatorCreationVersion: Int64? = nil,
            planTier: String? = nil,
            playgroundEvaluatorStrategy: String? = nil,
            premierPlanApprovalDate: String? = nil,
            privateNetworkConnectionsEnabled: Bool? = nil,
            promptOptimizationJobsEnabled: Bool? = nil,
            sandboxCreateRateLimits: [String: LangSmith.AuthnSandboxCreateRateLimit]? = nil,
            sandboxEnabled: Bool? = nil,
            sandboxNestedVirtualization: Bool? = nil,
            sandboxRestrictedEgress: Bool? = nil,
            showPlaygroundPromptCanvas: Bool? = nil,
            showUpdatedResourceTags: Bool? = nil,
            showUpdatedSidenav: Bool? = nil,
            startupPlanApprovalDate: String? = nil,
            tenantSkipTopkFacets: Bool? = nil,
            tunedEvalsEnabled: Bool? = nil,
            useExactSearchForPrompts: Bool? = nil
        ) {
            self.agentBuilderEnabled = agentBuilderEnabled
            self.allowCustomIframes = allowCustomIframes
            self.arbitraryCostTrackingEnabled = arbitraryCostTrackingEnabled
            self.byocEnabled = byocEnabled
            self.byocExternalId = byocExternalId
            self.byocMaxDataPlanes = byocMaxDataPlanes
            self.canAddSeats = canAddSeats
            self.canDisablePublicSharing = canDisablePublicSharing
            self.canRestrictBrowserSecrets = canRestrictBrowserSecrets
            self.canSetApiKeyMaxExpiry = canSetApiKeyMaxExpiry
            self.canUseAbac = canUseAbac
            self.canUseAuditLogs = canUseAuditLogs
            self.canUseBulkExport = canUseBulkExport
            self.canUseLanggraphCloud = canUseLanggraphCloud
            self.canUseLlmAuthProxy = canUseLlmAuthProxy
            self.canUseRbac = canUseRbac
            self.canUseSamlSso = canUseSamlSso
            self.clioEnabled = clioEnabled
            self.codeEvaluatorExecutionBatchSize = codeEvaluatorExecutionBatchSize
            self.datadogRumSessionSampleRate = datadogRumSessionSampleRate
            self.demoLgpNewGraphEnabled = demoLgpNewGraphEnabled
            self.devZeroDeploymentsEnabled = devZeroDeploymentsEnabled
            self.enableAlignEvaluators = enableAlignEvaluators
            self.enableBurndownVsCommitView = enableBurndownVsCommitView
            self.enableGranularUsageReporting = enableGranularUsageReporting
            self.enableLanggraphPricing = enableLanggraphPricing
            self.enableLgpListenersPage = enableLgpListenersPage
            self.enableMarkdownInTracing = enableMarkdownInTracing
            self.enablePricingRedesign = enablePricingRedesign
            self.enableQueryingV2Endpoints = enableQueryingV2Endpoints
            self.enableRunTreeStreaming = enableRunTreeStreaming
            self.enableThreadViewPlayground = enableThreadViewPlayground
            self.enableThreadsImprovements = enableThreadsImprovements
            self.engineDefaultEnabled = engineDefaultEnabled
            self.engineLcuSpendLimitMonthly = engineLcuSpendLimitMonthly
            self.extendedTraceRetentionDisabled = extendedTraceRetentionDisabled
            self.fleetBuiltinModelsEnabled = fleetBuiltinModelsEnabled
            self.fleetLcuSpendLimitMonthly = fleetLcuSpendLimitMonthly
            self.fleetUserModelKeysRequired = fleetUserModelKeysRequired
            self.freeDeploymentTtlDays = freeDeploymentTtlDays
            self.gatewayPiiRedactionEnabled = gatewayPiiRedactionEnabled
            self.ipAllowlistEnabled = ipAllowlistEnabled
            self.isAnonymous = isAnonymous
            self.kvDatasetMessageSupport = kvDatasetMessageSupport
            self.langchainProviderSpendLimitMonthly = langchainProviderSpendLimitMonthly
            self.langgraphDeployOwnCloudEnabled = langgraphDeployOwnCloudEnabled
            self.langgraphEnterpriseEnabled = langgraphEnterpriseEnabled
            self.langgraphRemoteReconcilerEnabled = langgraphRemoteReconcilerEnabled
            self.langsmithAlertsPocEnabled = langsmithAlertsPocEnabled
            self.langsmithChatCustomerMonthlyLsuMax = langsmithChatCustomerMonthlyLsuMax
            self.langsmithDeploymentDistributedRuntimeEnabled = langsmithDeploymentDistributedRuntimeEnabled
            self.langsmithDeploymentDrEnabledDev = langsmithDeploymentDrEnabledDev
            self.lgpTemplatesEnabled = lgpTemplatesEnabled
            self.llmGatewayEnabled = llmGatewayEnabled
            self.lmtEnabled = lmtEnabled
            self.lmtLsuSpendLimitMonthly = lmtLsuSpendLimitMonthly
            self.maxAgentBuilderAssistants = maxAgentBuilderAssistants
            self.maxAgentBuilderRuns = maxAgentBuilderRuns
            self.maxFreeLanggraphCloudDeployments = maxFreeLanggraphCloudDeployments
            self.maxIdentities = maxIdentities
            self.maxLanggraphCloudDeployments = maxLanggraphCloudDeployments
            self.maxPromptWebhooks = maxPromptWebhooks
            self.maxSandboxCpu = maxSandboxCpu
            self.maxSandboxCreateBurst = maxSandboxCreateBurst
            self.maxSandboxCreatesPerSecond = maxSandboxCreatesPerSecond
            self.maxSandboxMemory = maxSandboxMemory
            self.maxSandboxes = maxSandboxes
            self.maxWorkspaces = maxWorkspaces
            self.messageViewBatchRateLimitBurst = messageViewBatchRateLimitBurst
            self.messageViewBatchRateLimitPerSec = messageViewBatchRateLimitPerSec
            self.modelsConnectViaLangsmithEnabled = modelsConnectViaLangsmithEnabled
            self.newRuleEvaluatorCreationVersion = newRuleEvaluatorCreationVersion
            self.planTier = planTier
            self.playgroundEvaluatorStrategy = playgroundEvaluatorStrategy
            self.premierPlanApprovalDate = premierPlanApprovalDate
            self.privateNetworkConnectionsEnabled = privateNetworkConnectionsEnabled
            self.promptOptimizationJobsEnabled = promptOptimizationJobsEnabled
            self.sandboxCreateRateLimits = sandboxCreateRateLimits
            self.sandboxEnabled = sandboxEnabled
            self.sandboxNestedVirtualization = sandboxNestedVirtualization
            self.sandboxRestrictedEgress = sandboxRestrictedEgress
            self.showPlaygroundPromptCanvas = showPlaygroundPromptCanvas
            self.showUpdatedResourceTags = showUpdatedResourceTags
            self.showUpdatedSidenav = showUpdatedSidenav
            self.startupPlanApprovalDate = startupPlanApprovalDate
            self.tenantSkipTopkFacets = tenantSkipTopkFacets
            self.tunedEvalsEnabled = tunedEvalsEnabled
            self.useExactSearchForPrompts = useExactSearchForPrompts
        }
    }
}
