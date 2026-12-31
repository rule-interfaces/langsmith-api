public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCSFApi: Hashable, Sendable, JSON.Coded {
        public var operation: LangSmith.OCSFApi.Operation

        public init(operation: LangSmith.OCSFApi.Operation) {
            self.operation = operation
        }
    }
}

extension LangSmith.OCSFApi.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create_api_key": .createApiKey
            case "delete_api_key": .deleteApiKey
            case "create_personal_access_token": .createPersonalAccessToken
            case "delete_personal_access_token": .deletePersonalAccessToken
            case "revoke_personal_access_token": .revokePersonalAccessToken
            case "reinstate_personal_access_token": .reinstatePersonalAccessToken
            case "create_service_key": .createServiceKey
            case "delete_service_key": .deleteServiceKey
            case "update_service_key": .updateServiceKey
            case "create_role": .createRole
            case "update_role": .updateRole
            case "delete_role": .deleteRole
            case "upsert_role_restriction": .upsertRoleRestriction
            case "invite_user_to_org": .inviteUserToOrg
            case "invite_users_to_org_batch": .inviteUsersToOrgBatch
            case "add_basic_auth_users_to_org": .addBasicAuthUsersToOrg
            case "update_basic_auth_user": .updateBasicAuthUser
            case "delete_org_pending_member": .deleteOrgPendingMember
            case "update_org_pending_member": .updateOrgPendingMember
            case "delete_org_member": .deleteOrgMember
            case "update_org_member": .updateOrgMember
            case "create_sso_settings": .createSsoSettings
            case "update_sso_settings": .updateSsoSettings
            case "delete_sso_settings": .deleteSsoSettings
            case "update_default_sso_provision_organization": .updateDefaultSsoProvisionOrganization
            case "update_login_methods": .updateLoginMethods
            case "create_oidc_integration": .createOidcIntegration
            case "update_oidc_integration": .updateOidcIntegration
            case "delete_oidc_integration": .deleteOidcIntegration
            case "create_federation_rule": .createFederationRule
            case "update_federation_rule": .updateFederationRule
            case "delete_federation_rule": .deleteFederationRule
            case "create_oidc_sso_settings": .createOidcSsoSettings
            case "update_oidc_sso_settings": .updateOidcSsoSettings
            case "delete_oidc_sso_settings": .deleteOidcSsoSettings
            case "delete_oidc_sso_login_method": .deleteOidcSsoLoginMethod
            case "update_sso_login_protocol": .updateSsoLoginProtocol
            case "update_organization_info": .updateOrganizationInfo
            case "update_business_info": .updateBusinessInfo
            case "update_payment_plan": .updatePaymentPlan
            case "update_payment_method": .updatePaymentMethod
            case "create_payment_setup_intent": .createPaymentSetupIntent
            case "create_payment_checkout_session": .createPaymentCheckoutSession
            case "confirm_payment_checkout_session": .confirmPaymentCheckoutSession
            case "create_payment_account_link": .createPaymentAccountLink
            case "create_workspace": .createWorkspace
            case "update_workspace": .updateWorkspace
            case "delete_workspace": .deleteWorkspace
            case "add_member_to_workspace": .addMemberToWorkspace
            case "add_members_to_workspace_batch": .addMembersToWorkspaceBatch
            case "delete_workspace_member": .deleteWorkspaceMember
            case "update_workspace_member": .updateWorkspaceMember
            case "delete_workspace_pending_member": .deleteWorkspacePendingMember
            case "update_workspace_pending_member": .updateWorkspacePendingMember
            case "read_workspace_encrypted_secrets": .readWorkspaceEncryptedSecrets
            case "read_workspace_secrets": .readWorkspaceSecrets
            case "update_workspace_secrets": .updateWorkspaceSecrets
            case "delete_workspace_secret": .deleteWorkspaceSecret
            case "upsert_workspace_secret": .upsertWorkspaceSecret
            case "read_org_encrypted_secrets": .readOrgEncryptedSecrets
            case "update_org_secrets": .updateOrgSecrets
            case "unshare_entities": .unshareEntities
            case "upsert_slack_app_configuration": .upsertSlackAppConfiguration
            case "delete_slack_app_configuration": .deleteSlackAppConfiguration
            case "upsert_github_app_configuration": .upsertGithubAppConfiguration
            case "update_github_app_configuration": .updateGithubAppConfiguration
            case "delete_github_app_configuration": .deleteGithubAppConfiguration
            case "upsert_builtin_oauth_app": .upsertBuiltinOauthApp
            case "delete_builtin_oauth_app": .deleteBuiltinOauthApp
            case "upsert_gitlab_connection": .upsertGitlabConnection
            case "delete_gitlab_connection": .deleteGitlabConnection
            case "set_tenant_handle": .setTenantHandle
            case "create_tag_key": .createTagKey
            case "update_tag_key": .updateTagKey
            case "delete_tag_key": .deleteTagKey
            case "create_tag_value": .createTagValue
            case "update_tag_value": .updateTagValue
            case "delete_tag_value": .deleteTagValue
            case "create_tagging": .createTagging
            case "delete_tagging": .deleteTagging
            case "create_agent": .createAgent
            case "create_agent_environment": .createAgentEnvironment
            case "update_agent": .updateAgent
            case "delete_agent": .deleteAgent
            case "create_agent_runtime_binding": .createAgentRuntimeBinding
            case "update_agent_runtime": .updateAgentRuntime
            case "create_agent_environment_api_key": .createAgentEnvironmentApiKey
            case "delete_agent_environment_api_key": .deleteAgentEnvironmentApiKey
            case "create_agent_federated_login": .createAgentFederatedLogin
            case "delete_agent_federated_login": .deleteAgentFederatedLogin
            case "disable_agent_environment": .disableAgentEnvironment
            case "enable_agent_environment": .enableAgentEnvironment
            case "create_tracer_session": .createTracerSession
            case "update_tracer_session": .updateTracerSession
            case "delete_tracer_session": .deleteTracerSession
            case "delete_tracer_sessions": .deleteTracerSessions
            case "list_rules": .listRules
            case "delete_runs": .deleteRuns
            case "share_run": .shareRun
            case "unshare_run": .unshareRun
            case "share_thread": .shareThread
            case "unshare_thread": .unshareThread
            case "create_dataset": .createDataset
            case "create_csv_dataset": .createCsvDataset
            case "create_experiment_via_upload": .createExperimentViaUpload
            case "create_playground_experiment": .createPlaygroundExperiment
            case "create_comparative_experiment": .createComparativeExperiment
            case "delete_comparative_experiment": .deleteComparativeExperiment
            case "delete_dataset": .deleteDataset
            case "delete_datasets": .deleteDatasets
            case "update_dataset": .updateDataset
            case "update_dataset_version": .updateDatasetVersion
            case "update_dataset_splits": .updateDatasetSplits
            case "share_dataset": .shareDataset
            case "unshare_dataset": .unshareDataset
            case "clone_dataset": .cloneDataset
            case "download_dataset": .downloadDataset
            case "create_example": .createExample
            case "create_examples": .createExamples
            case "update_example": .updateExample
            case "update_examples": .updateExamples
            case "update_examples_metadata": .updateExamplesMetadata
            case "sync_examples": .syncExamples
            case "delete_example": .deleteExample
            case "delete_examples": .deleteExamples
            case "create_bulk_export": .createBulkExport
            case "cancel_bulk_export": .cancelBulkExport
            case "read_bulk_export_destination": .readBulkExportDestination
            case "create_bulk_export_destination": .createBulkExportDestination
            case "update_bulk_export_destination": .updateBulkExportDestination
            case "delete_bulk_export_destination": .deleteBulkExportDestination
            case "update_ttl_settings": .updateTtlSettings
            case "update_workspace_pat_access_policy": .updateWorkspacePatAccessPolicy
            case "update_usage_limit": .updateUsageLimit
            case "delete_usage_limit": .deleteUsageLimit
            case "create_model_price_map": .createModelPriceMap
            case "update_model_price_map": .updateModelPriceMap
            case "delete_model_price_map": .deleteModelPriceMap
            case "create_chart": .createChart
            case "update_chart": .updateChart
            case "delete_chart": .deleteChart
            case "create_chart_section": .createChartSection
            case "update_chart_section": .updateChartSection
            case "delete_chart_section": .deleteChartSection
            case "clone_chart_section": .cloneChartSection
            case "create_org_chart": .createOrgChart
            case "update_org_chart": .updateOrgChart
            case "delete_org_chart": .deleteOrgChart
            case "create_org_chart_section": .createOrgChartSection
            case "update_org_chart_section": .updateOrgChartSection
            case "delete_org_chart_section": .deleteOrgChartSection
            case "create_prompt_webhook": .createPromptWebhook
            case "update_prompt_webhook": .updatePromptWebhook
            case "delete_prompt_webhook": .deletePromptWebhook
            case "test_prompt_webhook": .testPromptWebhook
            case "create_deployment": .createDeployment
            case "update_deployment": .updateDeployment
            case "delete_deployment": .deleteDeployment
            case "cancel_deployment_runs": .cancelDeploymentRuns
            case "run_deployment_on_behalf_of": .runDeploymentOnBehalfOf
            case "act_on_deployment_on_behalf_of": .actOnDeploymentOnBehalfOf
            case "update_deployment_run_on_behalf_of": .updateDeploymentRunOnBehalfOf
            case "create_access_policy": .createAccessPolicy
            case "delete_access_policy": .deleteAccessPolicy
            case "list_access_policies": .listAccessPolicies
            case "read_access_policy": .readAccessPolicy
            case "update_access_policy": .updateAccessPolicy
            case "attach_access_policies": .attachAccessPolicies
            case "detach_access_policies": .detachAccessPolicies
            case "read_role_access_policies": .readRoleAccessPolicies
            case "read_team_access_policies": .readTeamAccessPolicies
            case "create_team": .createTeam
            case "update_team": .updateTeam
            case "delete_team": .deleteTeam
            case "add_team_members": .addTeamMembers
            case "attach_team_access_policy": .attachTeamAccessPolicy
            case "detach_team_access_policy": .detachTeamAccessPolicy
            case "remove_team_member": .removeTeamMember
            case "create_team_workspace_grant": .createTeamWorkspaceGrant
            case "update_team_workspace_grant": .updateTeamWorkspaceGrant
            case "delete_team_workspace_grant": .deleteTeamWorkspaceGrant
            case "read_user_group_access_policies": .readUserGroupAccessPolicies
            case "create_user_group": .createUserGroup
            case "update_user_group": .updateUserGroup
            case "delete_user_group": .deleteUserGroup
            case "add_user_group_members": .addUserGroupMembers
            case "attach_user_group_access_policy": .attachUserGroupAccessPolicy
            case "detach_user_group_access_policy": .detachUserGroupAccessPolicy
            case "remove_user_group_member": .removeUserGroupMember
            case "create_user_group_workspace_grant": .createUserGroupWorkspaceGrant
            case "update_user_group_workspace_grant": .updateUserGroupWorkspaceGrant
            case "delete_user_group_workspace_grant": .deleteUserGroupWorkspaceGrant
            case "create_scim_token": .createScimToken
            case "update_scim_token": .updateScimToken
            case "delete_scim_token": .deleteScimToken
            case "create_scim_user": .createScimUser
            case "update_scim_user": .updateScimUser
            case "delete_scim_user": .deleteScimUser
            case "create_scim_group": .createScimGroup
            case "update_scim_group": .updateScimGroup
            case "delete_scim_group": .deleteScimGroup
            case "create_prompt_canvas_quick_action": .createPromptCanvasQuickAction
            case "update_prompt_canvas_quick_action": .updatePromptCanvasQuickAction
            case "delete_prompt_canvas_quick_action": .deletePromptCanvasQuickAction
            case "create_fleet_usage_limit": .createFleetUsageLimit
            case "update_fleet_usage_limit": .updateFleetUsageLimit
            case "delete_fleet_usage_limit": .deleteFleetUsageLimit
            case "update_credential": .updateCredential
            case "delete_credential": .deleteCredential
            case "create_experiment_view_override": .createExperimentViewOverride
            case "update_experiment_view_override": .updateExperimentViewOverride
            case "delete_experiment_view_override": .deleteExperimentViewOverride
            case "create_alert_rule": .createAlertRule
            case "update_alert_rule": .updateAlertRule
            case "delete_alert_rule": .deleteAlertRule
            case "test_alert_rule": .testAlertRule
            case "create_forge_configuration": .createForgeConfiguration
            case "update_forge_configuration": .updateForgeConfiguration
            case "delete_forge_configuration": .deleteForgeConfiguration
            case "trigger_forge_configuration": .triggerForgeConfiguration
            case "add_annotation_queue_reviewer": .addAnnotationQueueReviewer
            case "remove_annotation_queue_reviewer": .removeAnnotationQueueReviewer
            case "get_annotation_queue_reviewers": .getAnnotationQueueReviewers
            case "create_custom_view": .createCustomView
            case "update_custom_view": .updateCustomView
            case "delete_custom_view": .deleteCustomView
            case "add_items_to_annotation_queue": .addItemsToAnnotationQueue
            case "delete_annotation_queue_item": .deleteAnnotationQueueItem
            case "update_annotation_queue_item": .updateAnnotationQueueItem
            case "set_annotation_queue_item_final": .setAnnotationQueueItemFinal
            case "clear_annotation_queue_item_final": .clearAnnotationQueueItemFinal
            case "update_annotation_queue_item_review": .updateAnnotationQueueItemReview
            case "get_annotation_queue_item_reviews": .getAnnotationQueueItemReviews
            case "get_annotation_queue_items": .getAnnotationQueueItems
            case "submit_nps_response": .submitNpsResponse
            case "submit_product_feedback": .submitProductFeedback
            case "update_trace_flight_score": .updateTraceFlightScore
            case "create_resource_grant": .createResourceGrant
            case "update_resource_grant": .updateResourceGrant
            case "delete_resource_grant": .deleteResourceGrant
            case "promote_org_resource": .promoteOrgResource
            case "list_org_resources": .listOrgResources
            case "remove_org_resource": .removeOrgResource
            case "create_approval_rule": .createApprovalRule
            case "update_approval_rule": .updateApprovalRule
            case "delete_approval_rule": .deleteApprovalRule
            case "decide_approval_request": .decideApprovalRequest
            case "create_snowflake_installation": .createSnowflakeInstallation
            case "disable_snowflake_installation": .disableSnowflakeInstallation
            case "create_mcp_server": .createMcpServer
            case "update_mcp_server": .updateMcpServer
            case "delete_mcp_server": .deleteMcpServer
            case "register_mcp_server_oauth": .registerMcpServerOauth
            case "create_mcp_credential_session": .createMcpCredentialSession
            case "invoke_mcp_server": .invokeMcpServer
            case "invoke_mcp_gateway": .invokeMcpGateway
            case "create_mcp_gateway": .createMcpGateway
            case "update_mcp_gateway": .updateMcpGateway
            case "delete_mcp_gateway": .deleteMcpGateway
            case "refresh_mcp_gateway_tools": .refreshMcpGatewayTools
            case "update_mcp_oidc_connection": .updateMcpOidcConnection
            case "delete_mcp_oidc_connection": .deleteMcpOidcConnection
            case "create_mcp_profile": .createMcpProfile
            case "update_mcp_profile": .updateMcpProfile
            case "delete_mcp_profile": .deleteMcpProfile
            case "create_agent_policy": .createAgentPolicy
            case "update_agent_policy": .updateAgentPolicy
            case "delete_agent_policy": .deleteAgentPolicy
            case "create_credential": .createCredential
            case "read_credential_secret": .readCredentialSecret
            case "read_credential_oauth2": .readCredentialOauth2
            case "create_oauth_provider": .createOauthProvider
            case "update_oauth_provider": .updateOauthProvider
            case "delete_oauth_provider": .deleteOauthProvider
            case "start_oauth_connection": .startOauthConnection
            case "confirm_oauth_connection": .confirmOauthConnection
            case "complete_oauth_connection": .completeOauthConnection
            case "start_agent_auth_secret_input": .startAgentAuthSecretInput
            case "create_agent_auth_connection": .createAgentAuthConnection
            case "update_agent_auth_connection": .updateAgentAuthConnection
            case "delete_agent_auth_connection": .deleteAgentAuthConnection
            case "update_agent_auth_app": .updateAgentAuthApp
            case "delete_agent_auth_app": .deleteAgentAuthApp
            case "create_agent_auth_app_installation": .createAgentAuthAppInstallation
            case "delete_agent_auth_app_installation": .deleteAgentAuthAppInstallation
            case "create_agent_auth_oidc_integration": .createAgentAuthOidcIntegration
            case "update_agent_auth_oidc_integration": .updateAgentAuthOidcIntegration
            case "delete_agent_auth_oidc_integration": .deleteAgentAuthOidcIntegration
            case "create_agent_auth_outbound_identity": .createAgentAuthOutboundIdentity
            case "update_agent_auth_outbound_identity": .updateAgentAuthOutboundIdentity
            case "delete_agent_auth_outbound_identity": .deleteAgentAuthOutboundIdentity
            case "issue_agent_auth_outbound_identity_token": .issueAgentAuthOutboundIdentityToken
            case "exchange_agent_auth_outbound_identity_token": .exchangeAgentAuthOutboundIdentityToken
            case "update_agent_auth_settings": .updateAgentAuthSettings
            case "resolve_agent_auth_agent": .resolveAgentAuthAgent
            case "link_agent_auth_principal_identity": .linkAgentAuthPrincipalIdentity
            case "unlink_agent_auth_principal_identity": .unlinkAgentAuthPrincipalIdentity
            case "create_agent_auth_app": .createAgentAuthApp
            case "create_deployments_github_repository": .createDeploymentsGithubRepository
            case "mint_agent_access_token": .mintAgentAccessToken
            case "exchange_workload_token": .exchangeWorkloadToken
            case "access_resource_with_oversight": .accessResourceWithOversight
            case "create_channel_subscription": .createChannelSubscription
            case "delete_channel_subscription": .deleteChannelSubscription
            case "create_tool": .createTool
            case "update_tool": .updateTool
            case "delete_tool": .deleteTool
            case "create_connection": .createConnection
            case "update_connection": .updateConnection
            case "delete_connection": .deleteConnection
            case "create_mcp_vendor_settings": .createMcpVendorSettings
            case "update_mcp_vendor_settings": .updateMcpVendorSettings
            case "delete_mcp_vendor_settings": .deleteMcpVendorSettings
            case "create_evaluator": .createEvaluator
            case "update_evaluator": .updateEvaluator
            case "delete_evaluator": .deleteEvaluator
            case "bulk_delete_evaluators": .bulkDeleteEvaluators
            case "test_evaluator": .testEvaluator
            case "upsert_feature_default_model": .upsertFeatureDefaultModel
            case "delete_feature_default_model": .deleteFeatureDefaultModel
            case "upsert_feature_disabled_model": .upsertFeatureDisabledModel
            case "delete_feature_disabled_model": .deleteFeatureDisabledModel
            case "create_fleet_webhook": .createFleetWebhook
            case "update_fleet_webhook": .updateFleetWebhook
            case "delete_fleet_webhook": .deleteFleetWebhook
            case "test_fleet_webhook": .testFleetWebhook
            case "create_webhook_destination": .createWebhookDestination
            case "update_webhook_destination": .updateWebhookDestination
            case "delete_webhook_destination": .deleteWebhookDestination
            case "test_webhook_destination": .testWebhookDestination
            case "create_commit": .createCommit
            case "create_hub_environment": .createHubEnvironment
            case "update_hub_environment": .updateHubEnvironment
            case "delete_hub_environment": .deleteHubEnvironment
            case "create_directory_commit": .createDirectoryCommit
            case "delete_directory": .deleteDirectory
            case "create_gateway_policy": .createGatewayPolicy
            case "update_gateway_policy": .updateGatewayPolicy
            case "delete_gateway_policy": .deleteGatewayPolicy
            case "connect_gateway_vendor_admin_key": .connectGatewayVendorAdminKey
            case "disconnect_gateway_vendor_admin_key": .disconnectGatewayVendorAdminKey
            case "invoke_gateway": .invokeGateway
            case "purchase_prepaid_gateway_provider_credits": .purchasePrepaidGatewayProviderCredits
            case "create_sandbox_proxy_profile": .createSandboxProxyProfile
            case "update_sandbox_proxy_profile": .updateSandboxProxyProfile
            case "delete_sandbox_proxy_profile": .deleteSandboxProxyProfile
            case "create_sandbox_policy": .createSandboxPolicy
            case "update_sandbox_policy": .updateSandboxPolicy
            case "delete_sandbox_policy": .deleteSandboxPolicy
            case "create_computer_environment": .createComputerEnvironment
            case "update_computer_environment": .updateComputerEnvironment
            case "archive_computer_environment": .archiveComputerEnvironment
            case "update_fleet_feedback": .updateFleetFeedback
            case "delete_fleet_feedback": .deleteFleetFeedback
            case "trigger_fleet_managed_tools_migration": .triggerFleetManagedToolsMigration
            case "list_sandbox_claims": .listSandboxClaims
            case "get_sandbox_claim": .getSandboxClaim
            case "get_sandbox_claim_status": .getSandboxClaimStatus
            case "create_sandbox_claim": .createSandboxClaim
            case "update_sandbox_claim": .updateSandboxClaim
            case "delete_sandbox_claim": .deleteSandboxClaim
            case "batch_delete_sandbox_claims": .batchDeleteSandboxClaims
            case "start_sandbox_claim": .startSandboxClaim
            case "stop_sandbox_claim": .stopSandboxClaim
            case "generate_sandbox_service_url": .generateSandboxServiceUrl
            case "generate_sandbox_download_url": .generateSandboxDownloadUrl
            case "capture_sandbox_snapshot": .captureSandboxSnapshot
            case "list_sandbox_snapshots": .listSandboxSnapshots
            case "get_sandbox_snapshot": .getSandboxSnapshot
            case "create_sandbox_snapshot": .createSandboxSnapshot
            case "tag_sandbox_snapshot": .tagSandboxSnapshot
            case "delete_sandbox_snapshot": .deleteSandboxSnapshot
            case "list_sandbox_volumes": .listSandboxVolumes
            case "get_sandbox_volume": .getSandboxVolume
            case "create_sandbox_volume": .createSandboxVolume
            case "clone_sandbox_volume": .cloneSandboxVolume
            case "update_sandbox_volume": .updateSandboxVolume
            case "delete_sandbox_volume": .deleteSandboxVolume
            case "list_sandbox_registries": .listSandboxRegistries
            case "get_sandbox_registry": .getSandboxRegistry
            case "create_sandbox_registry": .createSandboxRegistry
            case "update_sandbox_registry": .updateSandboxRegistry
            case "delete_sandbox_registry": .deleteSandboxRegistry
            case "list_sandbox_functions": .listSandboxFunctions
            case "get_sandbox_function": .getSandboxFunction
            case "create_sandbox_function": .createSandboxFunction
            case "update_sandbox_function": .updateSandboxFunction
            case "deploy_sandbox_function": .deploySandboxFunction
            case "delete_sandbox_function": .deleteSandboxFunction
            case "generate_sandbox_function_token": .generateSandboxFunctionToken
            case "get_sandbox_function_logs": .getSandboxFunctionLogs
            case "activate_sandbox_cluster": .activateSandboxCluster
            case "cordon_sandbox_cluster": .cordonSandboxCluster
            case "retire_sandbox_cluster": .retireSandboxCluster
            case "update_sandbox_cluster_volume_uuid": .updateSandboxClusterVolumeUuid
            case "update_sandbox_recreate_refusal": .updateSandboxRecreateRefusal
            case "map_sandbox_workspace_cluster": .mapSandboxWorkspaceCluster
            case "unmap_sandbox_workspace_cluster": .unmapSandboxWorkspaceCluster
            case "register_sandbox_cluster": .registerSandboxCluster
            case "rotate_sandbox_cluster_secret": .rotateSandboxClusterSecret
            case "finish_sandbox_cluster_rotation": .finishSandboxClusterRotation
            case "set_sandbox_cluster_default": .setSandboxClusterDefault
            case "forget_sandbox_cluster": .forgetSandboxCluster
            case "create_data_plane": .createDataPlane
            case "delete_data_plane": .deleteDataPlane
            case "update_data_plane": .updateDataPlane
            case "create_annotation_queue": .createAnnotationQueue
            case "populate_annotation_queue": .populateAnnotationQueue
            case "delete_annotation_queue": .deleteAnnotationQueue
            case "delete_annotation_queues": .deleteAnnotationQueues
            case "update_annotation_queue": .updateAnnotationQueue
            case "add_runs_to_annotation_queue": .addRunsToAnnotationQueue
            case "export_annotation_queue": .exportAnnotationQueue
            case "update_annotation_queue_run": .updateAnnotationQueueRun
            case "delete_annotation_queue_run": .deleteAnnotationQueueRun
            case "delete_annotation_queue_runs": .deleteAnnotationQueueRuns
            case "create_annotation_queue_run_status": .createAnnotationQueueRunStatus
            case "create_annotation_queue_item_status": .createAnnotationQueueItemStatus
            case "login": .login
            case "send_sso_email_confirmation": .sendSsoEmailConfirmation
            case "confirm_sso_user_email": .confirmSsoUserEmail
            case "provision_sso_user": .provisionSsoUser
            case "execute_custom_code": .executeCustomCode
            case "generate_dataset": .generateDataset
            case "evaluate_experiment": .evaluateExperiment
            case "create_feedback": .createFeedback
            case "create_feedback_formula": .createFeedbackFormula
            case "update_feedback_formula": .updateFeedbackFormula
            case "delete_feedback_formula": .deleteFeedbackFormula
            case "create_feedback_config": .createFeedbackConfig
            case "update_feedback_config": .updateFeedbackConfig
            case "delete_feedback_config": .deleteFeedbackConfig
            case "invalidate_mcp_tools_cache": .invalidateMcpToolsCache
            case "mcp_proxy": .mcpProxy
            case "create_onboarding_state": .createOnboardingState
            case "update_onboarding_state": .updateOnboardingState
            case "create_organization": .createOrganization
            case "delete_organization": .deleteOrganization
            case "delete_pending_organization_invite": .deletePendingOrganizationInvite
            case "claim_pending_organization_invite": .claimPendingOrganizationInvite
            case "create_playground_settings": .createPlaygroundSettings
            case "update_playground_settings": .updatePlaygroundSettings
            case "delete_playground_settings": .deletePlaygroundSettings
            case "create_service_account": .createServiceAccount
            case "update_service_account": .updateServiceAccount
            case "delete_service_account": .deleteServiceAccount
            case "create_tenant": .createTenant
            case "create_filter_view": .createFilterView
            case "update_filter_view": .updateFilterView
            case "rename_filter_view": .renameFilterView
            case "delete_filter_view": .deleteFilterView
            case "create_redaction_rule": .createRedactionRule
            case "update_redaction_rule": .updateRedactionRule
            case "delete_redaction_rule": .deleteRedactionRule
            case "update_redaction_settings": .updateRedactionSettings
            case "create_insights_job": .createInsightsJob
            case "create_insights_job_config": .createInsightsJobConfig
            case "update_insights_job_config": .updateInsightsJobConfig
            case "delete_insights_job_config": .deleteInsightsJobConfig
            case "update_insights_job": .updateInsightsJob
            case "delete_insights_job": .deleteInsightsJob
            case "read_charts": .readCharts
            case "read_chart_preview": .readChartPreview
            case "read_chart": .readChart
            case "read_chart_section": .readChartSection
            case "validate_example": .validateExample
            case "validate_examples": .validateExamples
            case "read_shared_delta": .readSharedDelta
            case "read_shared_delta_stream": .readSharedDeltaStream
            case "generate_shared_dataset_query": .generateSharedDatasetQuery
            case "generate_runs_query": .generateRunsQuery
            case "read_tracing_dashboard": .readTracingDashboard
            case "generate_insights_job_config": .generateInsightsJobConfig
            case "read_dataset_delta": .readDatasetDelta
            case "delete_pending_workspace_invite": .deletePendingWorkspaceInvite
            case "claim_pending_workspace_invite": .claimPendingWorkspaceInvite
            case "list_annotation_queues": .listAnnotationQueues
            case "get_annotation_queue": .getAnnotationQueue
            case "get_annotation_queue_runs": .getAnnotationQueueRuns
            case "get_annotation_queue_run": .getAnnotationQueueRun
            case "get_annotation_queues_for_run": .getAnnotationQueuesForRun
            case "get_annotation_queue_size": .getAnnotationQueueSize
            case "get_annotation_queue_archived_size": .getAnnotationQueueArchivedSize
            case "get_annotation_queue_total_size": .getAnnotationQueueTotalSize
            case "resolve_annotation_queue_run": .resolveAnnotationQueueRun
            case "get_audit_logs": .getAuditLogs
            case "get_sso_settings": .getSsoSettings
            case "list_bulk_exports": .listBulkExports
            case "list_bulk_export_destinations": .listBulkExportDestinations
            case "get_bulk_export": .getBulkExport
            case "get_bulk_export_runs": .getBulkExportRuns
            case "get_bulk_export_run": .getBulkExportRun
            case "get_bulk_export_runs_filtered": .getBulkExportRunsFiltered
            case "list_chart_sections": .listChartSections
            case "get_dataset_versions": .getDatasetVersions
            case "diff_dataset_versions": .diffDatasetVersions
            case "get_dataset_version": .getDatasetVersion
            case "read_dataset_share_state": .readDatasetShareState
            case "count_examples": .countExamples
            case "list_feedback_formulas": .listFeedbackFormulas
            case "get_feedback_formula": .getFeedbackFormula
            case "list_feedback_configs": .listFeedbackConfigs
            case "get_mcp_tools": .getMcpTools
            case "mcp_proxy_get": .mcpProxyGet
            case "get_onboarding_state": .getOnboardingState
            case "read_model_price_map": .readModelPriceMap
            case "list_organizations": .listOrganizations
            case "get_organization_info": .getOrganizationInfo
            case "get_organization_billing_info": .getOrganizationBillingInfo
            case "get_org_dashboard": .getOrgDashboard
            case "get_company_info": .getCompanyInfo
            case "list_organization_roles": .listOrganizationRoles
            case "list_permissions": .listPermissions
            case "list_pending_organization_invites": .listPendingOrganizationInvites
            case "list_org_members": .listOrgMembers
            case "get_org_usage": .getOrgUsage
            case "get_granular_usage_traces": .getGranularUsageTraces
            case "export_granular_usage_traces_csv": .exportGranularUsageTracesCsv
            case "get_granular_usage_deployments": .getGranularUsageDeployments
            case "export_granular_usage_deployments_csv": .exportGranularUsageDeploymentsCsv
            case "export_usage_backfill_csv": .exportUsageBackfillCsv
            case "get_login_methods": .getLoginMethods
            case "get_sso_settings_current": .getSsoSettingsCurrent
            case "list_org_service_keys": .listOrgServiceKeys
            case "list_org_personal_access_tokens": .listOrgPersonalAccessTokens
            case "list_all_org_personal_access_tokens": .listAllOrgPersonalAccessTokens
            case "list_service_accounts": .listServiceAccounts
            case "get_service_account": .getServiceAccount
            case "list_filter_views": .listFilterViews
            case "get_filter_view": .getFilterView
            case "list_insights_jobs": .listInsightsJobs
            case "list_insights_job_configs": .listInsightsJobConfigs
            case "get_insights_job": .getInsightsJob
            case "get_insights_job_runs": .getInsightsJobRuns
            case "get_run_cluster": .getRunCluster
            case "get_usage_limits": .getUsageLimits
            case "get_org_usage_limits": .getOrgUsageLimits
            case "list_workspaces": .listWorkspaces
            case "list_pending_workspace_invites": .listPendingWorkspaceInvites
            case "get_workspace_stats": .getWorkspaceStats
            case "list_workspace_members": .listWorkspaceMembers
            case "get_shared_tokens": .getSharedTokens
            case "get_workspace_usage_limits_info": .getWorkspaceUsageLimitsInfo
            case "list_tag_keys": .listTagKeys
            case "get_tag_key": .getTagKey
            case "list_tag_values": .listTagValues
            case "get_tag_value": .getTagValue
            case "list_tags": .listTags
            case "list_tags_for_resource": .listTagsForResource
            case "list_taggings": .listTaggings
            case "get_shared_examples_count": .getSharedExamplesCount
            case "list_datasets": .listDatasets
            case "list_dataset_versions": .listDatasetVersions
            case "list_examples": .listExamples
            case "get_example": .getExample
            case "get_experiment_view_overrides": .getExperimentViewOverrides
            case "get_experiment_view_override": .getExperimentViewOverride
            case "get_dataset_comparison_view": .getDatasetComparisonView
            case "stream_dataset_comparison_view": .streamDatasetComparisonView
            case "stream_feedback_delta": .streamFeedbackDelta
            case "read_comparative_experiments": .readComparativeExperiments
            case "stream_grouped_experiments": .streamGroupedExperiments
            case "read_tracer_session": .readTracerSession
            case "get_run_url": .getRunUrl
            case "query_run": .queryRun
            case "query_runs": .queryRuns
            case "batch_query_runs": .batchQueryRuns
            case "query_trace": .queryTrace
            case "query_traces": .queryTraces
            case "query_trace_messages": .queryTraceMessages
            case "batch_query_trace_messages": .batchQueryTraceMessages
            case "query_thread_messages": .queryThreadMessages
            case "query_single_thread_stats": .querySingleThreadStats
            case "query_thread_stats": .queryThreadStats
            case "query_thread_traces": .queryThreadTraces
            case "query_threads": .queryThreads
            case "list_github_thread_outcomes": .listGithubThreadOutcomes
            case "query_github_thread_outcomes": .queryGithubThreadOutcomes
            case "list_pairwise_queues": .listPairwiseQueues
            case "get_pairwise_queue": .getPairwiseQueue
            case "list_pairwise_entries": .listPairwiseEntries
            case "read_run": .readRun
            case "read_runs": .readRuns
            case "read_example": .readExample
            case "read_examples": .readExamples
            case "read_feedback": .readFeedback
            case "read_feedbacks": .readFeedbacks
            case "create_license_share_link": .createLicenseShareLink
            case "create_provisioned_saas_org": .createProvisionedSaasOrg
            case "mint_self_hosted_license": .mintSelfHostedLicense
            case "invite_provisioned_org_member": .inviteProvisionedOrgMember
            case "create_self_hosted_customer": .createSelfHostedCustomer
            case "update_self_hosted_customer": .updateSelfHostedCustomer
            case "update_self_hosted_license": .updateSelfHostedLicense
            case "get_self_hosted_customer": .getSelfHostedCustomer
            case "get_provisioned_saas_org": .getProvisionedSaasOrg
            case "update_provisioned_saas_org": .updateProvisionedSaasOrg
            case "get_entitlements": .getEntitlements
            case "update_entitlements": .updateEntitlements
            case "delete_entitlements": .deleteEntitlements
            case "create_oauth_client": .createOauthClient
            case "update_oauth_client": .updateOauthClient
            case "delete_oauth_client": .deleteOauthClient
            case "rotate_oauth_client_secret": .rotateOauthClientSecret
            case "revoke_oauth_grant": .revokeOauthGrant
            case "create_custom_app": .createCustomApp
            case "list_custom_apps": .listCustomApps
            case "update_custom_app": .updateCustomApp
            case "delete_custom_app": .deleteCustomApp
            case "bulk_delete_custom_apps": .bulkDeleteCustomApps
            case "update_custom_app_share": .updateCustomAppShare
            case "update_custom_app_claim": .updateCustomAppClaim
            case "download_custom_app_source": .downloadCustomAppSource
            case "create_custom_app_editing_credential": .createCustomAppEditingCredential
            case "create_custom_app_editing_sandbox": .createCustomAppEditingSandbox
            case "delete_custom_app_editing_sandbox": .deleteCustomAppEditingSandbox
            case "create_taskset": .createTaskset
            case "update_taskset": .updateTaskset
            case "delete_taskset": .deleteTaskset
            case "create_taskset_version": .createTasksetVersion
            case "download_taskset_bundle": .downloadTasksetBundle
            case "create_taskset_task": .createTasksetTask
            case "create_taskset_task_version": .createTasksetTaskVersion
            case "delete_taskset_task": .deleteTasksetTask
            case "get_taskset_task_file_content": .getTasksetTaskFileContent
            case "create_taskset_world": .createTasksetWorld
            case "create_taskset_world_version": .createTasksetWorldVersion
            case "get_taskset_world_file_content": .getTasksetWorldFileContent
            case "create_taskset_run": .createTasksetRun
            case "cancel_taskset_run": .cancelTasksetRun
            case "upload_taskset_run_artifacts": .uploadTasksetRunArtifacts
            case "download_taskset_run_artifacts": .downloadTasksetRunArtifacts
            case "create_taskset_build_reply": .createTasksetBuildReply
            case "cancel_taskset_build": .cancelTasksetBuild
            case "resolve_taskset_build_flag": .resolveTasksetBuildFlag
            case "resolve_taskset_build_blocker": .resolveTasksetBuildBlocker
            case "create_simulation": .createSimulation
            case "update_simulation": .updateSimulation
            case "delete_simulation": .deleteSimulation
            case "get_simulation_file_content": .getSimulationFileContent
            case "download_simulation_bundle": .downloadSimulationBundle
            case "upload_simulation_world": .uploadSimulationWorld
            case "upload_simulation_agent_service_graph": .uploadSimulationAgentServiceGraph
            case "upload_simulation_task": .uploadSimulationTask
            case "delete_simulation_task": .deleteSimulationTask
            case "create_simulation_version": .createSimulationVersion
            case "create_simulation_build_reply": .createSimulationBuildReply
            case "cancel_simulation_build": .cancelSimulationBuild
            case "resume_simulation_build": .resumeSimulationBuild
            case "publish_simulation_version": .publishSimulationVersion
            case "create_simulation_run": .createSimulationRun
            case "upload_simulation_run_world": .uploadSimulationRunWorld
            case "upload_simulation_run_agent_service_graph": .uploadSimulationRunAgentServiceGraph
            case "upload_simulation_run_task": .uploadSimulationRunTask
            case "delete_simulation_run_task": .deleteSimulationRunTask
            case "start_simulation_run": .startSimulationRun
            case "cancel_simulation_run": .cancelSimulationRun
            case "download_simulation_run_bundle": .downloadSimulationRunBundle
            case "upload_simulation_run_artifacts": .uploadSimulationRunArtifacts
            case "download_simulation_run_artifacts": .downloadSimulationRunArtifacts
            case "create_simulation_flag_or_blocker": .createSimulationFlagOrBlocker
            case "resolve_simulation_flag_or_blocker": .resolveSimulationFlagOrBlocker
            case "create_red_team_target": .createRedTeamTarget
            case "create_red_team_run": .createRedTeamRun
            case "cancel_red_team_run": .cancelRedTeamRun
            case "update_red_team_target": .updateRedTeamTarget
            case "update_red_team_issue": .updateRedTeamIssue
            case "test_red_team_connection": .testRedTeamConnection
            case "refresh_red_team_discovery": .refreshRedTeamDiscovery
            case "test_op_generic": .testOpGeneric
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .createApiKey: "create_api_key"
        case .deleteApiKey: "delete_api_key"
        case .createPersonalAccessToken: "create_personal_access_token"
        case .deletePersonalAccessToken: "delete_personal_access_token"
        case .revokePersonalAccessToken: "revoke_personal_access_token"
        case .reinstatePersonalAccessToken: "reinstate_personal_access_token"
        case .createServiceKey: "create_service_key"
        case .deleteServiceKey: "delete_service_key"
        case .updateServiceKey: "update_service_key"
        case .createRole: "create_role"
        case .updateRole: "update_role"
        case .deleteRole: "delete_role"
        case .upsertRoleRestriction: "upsert_role_restriction"
        case .inviteUserToOrg: "invite_user_to_org"
        case .inviteUsersToOrgBatch: "invite_users_to_org_batch"
        case .addBasicAuthUsersToOrg: "add_basic_auth_users_to_org"
        case .updateBasicAuthUser: "update_basic_auth_user"
        case .deleteOrgPendingMember: "delete_org_pending_member"
        case .updateOrgPendingMember: "update_org_pending_member"
        case .deleteOrgMember: "delete_org_member"
        case .updateOrgMember: "update_org_member"
        case .createSsoSettings: "create_sso_settings"
        case .updateSsoSettings: "update_sso_settings"
        case .deleteSsoSettings: "delete_sso_settings"
        case .updateDefaultSsoProvisionOrganization: "update_default_sso_provision_organization"
        case .updateLoginMethods: "update_login_methods"
        case .createOidcIntegration: "create_oidc_integration"
        case .updateOidcIntegration: "update_oidc_integration"
        case .deleteOidcIntegration: "delete_oidc_integration"
        case .createFederationRule: "create_federation_rule"
        case .updateFederationRule: "update_federation_rule"
        case .deleteFederationRule: "delete_federation_rule"
        case .createOidcSsoSettings: "create_oidc_sso_settings"
        case .updateOidcSsoSettings: "update_oidc_sso_settings"
        case .deleteOidcSsoSettings: "delete_oidc_sso_settings"
        case .deleteOidcSsoLoginMethod: "delete_oidc_sso_login_method"
        case .updateSsoLoginProtocol: "update_sso_login_protocol"
        case .updateOrganizationInfo: "update_organization_info"
        case .updateBusinessInfo: "update_business_info"
        case .updatePaymentPlan: "update_payment_plan"
        case .updatePaymentMethod: "update_payment_method"
        case .createPaymentSetupIntent: "create_payment_setup_intent"
        case .createPaymentCheckoutSession: "create_payment_checkout_session"
        case .confirmPaymentCheckoutSession: "confirm_payment_checkout_session"
        case .createPaymentAccountLink: "create_payment_account_link"
        case .createWorkspace: "create_workspace"
        case .updateWorkspace: "update_workspace"
        case .deleteWorkspace: "delete_workspace"
        case .addMemberToWorkspace: "add_member_to_workspace"
        case .addMembersToWorkspaceBatch: "add_members_to_workspace_batch"
        case .deleteWorkspaceMember: "delete_workspace_member"
        case .updateWorkspaceMember: "update_workspace_member"
        case .deleteWorkspacePendingMember: "delete_workspace_pending_member"
        case .updateWorkspacePendingMember: "update_workspace_pending_member"
        case .readWorkspaceEncryptedSecrets: "read_workspace_encrypted_secrets"
        case .readWorkspaceSecrets: "read_workspace_secrets"
        case .updateWorkspaceSecrets: "update_workspace_secrets"
        case .deleteWorkspaceSecret: "delete_workspace_secret"
        case .upsertWorkspaceSecret: "upsert_workspace_secret"
        case .readOrgEncryptedSecrets: "read_org_encrypted_secrets"
        case .updateOrgSecrets: "update_org_secrets"
        case .unshareEntities: "unshare_entities"
        case .upsertSlackAppConfiguration: "upsert_slack_app_configuration"
        case .deleteSlackAppConfiguration: "delete_slack_app_configuration"
        case .upsertGithubAppConfiguration: "upsert_github_app_configuration"
        case .updateGithubAppConfiguration: "update_github_app_configuration"
        case .deleteGithubAppConfiguration: "delete_github_app_configuration"
        case .upsertBuiltinOauthApp: "upsert_builtin_oauth_app"
        case .deleteBuiltinOauthApp: "delete_builtin_oauth_app"
        case .upsertGitlabConnection: "upsert_gitlab_connection"
        case .deleteGitlabConnection: "delete_gitlab_connection"
        case .setTenantHandle: "set_tenant_handle"
        case .createTagKey: "create_tag_key"
        case .updateTagKey: "update_tag_key"
        case .deleteTagKey: "delete_tag_key"
        case .createTagValue: "create_tag_value"
        case .updateTagValue: "update_tag_value"
        case .deleteTagValue: "delete_tag_value"
        case .createTagging: "create_tagging"
        case .deleteTagging: "delete_tagging"
        case .createAgent: "create_agent"
        case .createAgentEnvironment: "create_agent_environment"
        case .updateAgent: "update_agent"
        case .deleteAgent: "delete_agent"
        case .createAgentRuntimeBinding: "create_agent_runtime_binding"
        case .updateAgentRuntime: "update_agent_runtime"
        case .createAgentEnvironmentApiKey: "create_agent_environment_api_key"
        case .deleteAgentEnvironmentApiKey: "delete_agent_environment_api_key"
        case .createAgentFederatedLogin: "create_agent_federated_login"
        case .deleteAgentFederatedLogin: "delete_agent_federated_login"
        case .disableAgentEnvironment: "disable_agent_environment"
        case .enableAgentEnvironment: "enable_agent_environment"
        case .createTracerSession: "create_tracer_session"
        case .updateTracerSession: "update_tracer_session"
        case .deleteTracerSession: "delete_tracer_session"
        case .deleteTracerSessions: "delete_tracer_sessions"
        case .listRules: "list_rules"
        case .deleteRuns: "delete_runs"
        case .shareRun: "share_run"
        case .unshareRun: "unshare_run"
        case .shareThread: "share_thread"
        case .unshareThread: "unshare_thread"
        case .createDataset: "create_dataset"
        case .createCsvDataset: "create_csv_dataset"
        case .createExperimentViaUpload: "create_experiment_via_upload"
        case .createPlaygroundExperiment: "create_playground_experiment"
        case .createComparativeExperiment: "create_comparative_experiment"
        case .deleteComparativeExperiment: "delete_comparative_experiment"
        case .deleteDataset: "delete_dataset"
        case .deleteDatasets: "delete_datasets"
        case .updateDataset: "update_dataset"
        case .updateDatasetVersion: "update_dataset_version"
        case .updateDatasetSplits: "update_dataset_splits"
        case .shareDataset: "share_dataset"
        case .unshareDataset: "unshare_dataset"
        case .cloneDataset: "clone_dataset"
        case .downloadDataset: "download_dataset"
        case .createExample: "create_example"
        case .createExamples: "create_examples"
        case .updateExample: "update_example"
        case .updateExamples: "update_examples"
        case .updateExamplesMetadata: "update_examples_metadata"
        case .syncExamples: "sync_examples"
        case .deleteExample: "delete_example"
        case .deleteExamples: "delete_examples"
        case .createBulkExport: "create_bulk_export"
        case .cancelBulkExport: "cancel_bulk_export"
        case .readBulkExportDestination: "read_bulk_export_destination"
        case .createBulkExportDestination: "create_bulk_export_destination"
        case .updateBulkExportDestination: "update_bulk_export_destination"
        case .deleteBulkExportDestination: "delete_bulk_export_destination"
        case .updateTtlSettings: "update_ttl_settings"
        case .updateWorkspacePatAccessPolicy: "update_workspace_pat_access_policy"
        case .updateUsageLimit: "update_usage_limit"
        case .deleteUsageLimit: "delete_usage_limit"
        case .createModelPriceMap: "create_model_price_map"
        case .updateModelPriceMap: "update_model_price_map"
        case .deleteModelPriceMap: "delete_model_price_map"
        case .createChart: "create_chart"
        case .updateChart: "update_chart"
        case .deleteChart: "delete_chart"
        case .createChartSection: "create_chart_section"
        case .updateChartSection: "update_chart_section"
        case .deleteChartSection: "delete_chart_section"
        case .cloneChartSection: "clone_chart_section"
        case .createOrgChart: "create_org_chart"
        case .updateOrgChart: "update_org_chart"
        case .deleteOrgChart: "delete_org_chart"
        case .createOrgChartSection: "create_org_chart_section"
        case .updateOrgChartSection: "update_org_chart_section"
        case .deleteOrgChartSection: "delete_org_chart_section"
        case .createPromptWebhook: "create_prompt_webhook"
        case .updatePromptWebhook: "update_prompt_webhook"
        case .deletePromptWebhook: "delete_prompt_webhook"
        case .testPromptWebhook: "test_prompt_webhook"
        case .createDeployment: "create_deployment"
        case .updateDeployment: "update_deployment"
        case .deleteDeployment: "delete_deployment"
        case .cancelDeploymentRuns: "cancel_deployment_runs"
        case .runDeploymentOnBehalfOf: "run_deployment_on_behalf_of"
        case .actOnDeploymentOnBehalfOf: "act_on_deployment_on_behalf_of"
        case .updateDeploymentRunOnBehalfOf: "update_deployment_run_on_behalf_of"
        case .createAccessPolicy: "create_access_policy"
        case .deleteAccessPolicy: "delete_access_policy"
        case .listAccessPolicies: "list_access_policies"
        case .readAccessPolicy: "read_access_policy"
        case .updateAccessPolicy: "update_access_policy"
        case .attachAccessPolicies: "attach_access_policies"
        case .detachAccessPolicies: "detach_access_policies"
        case .readRoleAccessPolicies: "read_role_access_policies"
        case .readTeamAccessPolicies: "read_team_access_policies"
        case .createTeam: "create_team"
        case .updateTeam: "update_team"
        case .deleteTeam: "delete_team"
        case .addTeamMembers: "add_team_members"
        case .attachTeamAccessPolicy: "attach_team_access_policy"
        case .detachTeamAccessPolicy: "detach_team_access_policy"
        case .removeTeamMember: "remove_team_member"
        case .createTeamWorkspaceGrant: "create_team_workspace_grant"
        case .updateTeamWorkspaceGrant: "update_team_workspace_grant"
        case .deleteTeamWorkspaceGrant: "delete_team_workspace_grant"
        case .readUserGroupAccessPolicies: "read_user_group_access_policies"
        case .createUserGroup: "create_user_group"
        case .updateUserGroup: "update_user_group"
        case .deleteUserGroup: "delete_user_group"
        case .addUserGroupMembers: "add_user_group_members"
        case .attachUserGroupAccessPolicy: "attach_user_group_access_policy"
        case .detachUserGroupAccessPolicy: "detach_user_group_access_policy"
        case .removeUserGroupMember: "remove_user_group_member"
        case .createUserGroupWorkspaceGrant: "create_user_group_workspace_grant"
        case .updateUserGroupWorkspaceGrant: "update_user_group_workspace_grant"
        case .deleteUserGroupWorkspaceGrant: "delete_user_group_workspace_grant"
        case .createScimToken: "create_scim_token"
        case .updateScimToken: "update_scim_token"
        case .deleteScimToken: "delete_scim_token"
        case .createScimUser: "create_scim_user"
        case .updateScimUser: "update_scim_user"
        case .deleteScimUser: "delete_scim_user"
        case .createScimGroup: "create_scim_group"
        case .updateScimGroup: "update_scim_group"
        case .deleteScimGroup: "delete_scim_group"
        case .createPromptCanvasQuickAction: "create_prompt_canvas_quick_action"
        case .updatePromptCanvasQuickAction: "update_prompt_canvas_quick_action"
        case .deletePromptCanvasQuickAction: "delete_prompt_canvas_quick_action"
        case .createFleetUsageLimit: "create_fleet_usage_limit"
        case .updateFleetUsageLimit: "update_fleet_usage_limit"
        case .deleteFleetUsageLimit: "delete_fleet_usage_limit"
        case .updateCredential: "update_credential"
        case .deleteCredential: "delete_credential"
        case .createExperimentViewOverride: "create_experiment_view_override"
        case .updateExperimentViewOverride: "update_experiment_view_override"
        case .deleteExperimentViewOverride: "delete_experiment_view_override"
        case .createAlertRule: "create_alert_rule"
        case .updateAlertRule: "update_alert_rule"
        case .deleteAlertRule: "delete_alert_rule"
        case .testAlertRule: "test_alert_rule"
        case .createForgeConfiguration: "create_forge_configuration"
        case .updateForgeConfiguration: "update_forge_configuration"
        case .deleteForgeConfiguration: "delete_forge_configuration"
        case .triggerForgeConfiguration: "trigger_forge_configuration"
        case .addAnnotationQueueReviewer: "add_annotation_queue_reviewer"
        case .removeAnnotationQueueReviewer: "remove_annotation_queue_reviewer"
        case .getAnnotationQueueReviewers: "get_annotation_queue_reviewers"
        case .createCustomView: "create_custom_view"
        case .updateCustomView: "update_custom_view"
        case .deleteCustomView: "delete_custom_view"
        case .addItemsToAnnotationQueue: "add_items_to_annotation_queue"
        case .deleteAnnotationQueueItem: "delete_annotation_queue_item"
        case .updateAnnotationQueueItem: "update_annotation_queue_item"
        case .setAnnotationQueueItemFinal: "set_annotation_queue_item_final"
        case .clearAnnotationQueueItemFinal: "clear_annotation_queue_item_final"
        case .updateAnnotationQueueItemReview: "update_annotation_queue_item_review"
        case .getAnnotationQueueItemReviews: "get_annotation_queue_item_reviews"
        case .getAnnotationQueueItems: "get_annotation_queue_items"
        case .submitNpsResponse: "submit_nps_response"
        case .submitProductFeedback: "submit_product_feedback"
        case .updateTraceFlightScore: "update_trace_flight_score"
        case .createResourceGrant: "create_resource_grant"
        case .updateResourceGrant: "update_resource_grant"
        case .deleteResourceGrant: "delete_resource_grant"
        case .promoteOrgResource: "promote_org_resource"
        case .listOrgResources: "list_org_resources"
        case .removeOrgResource: "remove_org_resource"
        case .createApprovalRule: "create_approval_rule"
        case .updateApprovalRule: "update_approval_rule"
        case .deleteApprovalRule: "delete_approval_rule"
        case .decideApprovalRequest: "decide_approval_request"
        case .createSnowflakeInstallation: "create_snowflake_installation"
        case .disableSnowflakeInstallation: "disable_snowflake_installation"
        case .createMcpServer: "create_mcp_server"
        case .updateMcpServer: "update_mcp_server"
        case .deleteMcpServer: "delete_mcp_server"
        case .registerMcpServerOauth: "register_mcp_server_oauth"
        case .createMcpCredentialSession: "create_mcp_credential_session"
        case .invokeMcpServer: "invoke_mcp_server"
        case .invokeMcpGateway: "invoke_mcp_gateway"
        case .createMcpGateway: "create_mcp_gateway"
        case .updateMcpGateway: "update_mcp_gateway"
        case .deleteMcpGateway: "delete_mcp_gateway"
        case .refreshMcpGatewayTools: "refresh_mcp_gateway_tools"
        case .updateMcpOidcConnection: "update_mcp_oidc_connection"
        case .deleteMcpOidcConnection: "delete_mcp_oidc_connection"
        case .createMcpProfile: "create_mcp_profile"
        case .updateMcpProfile: "update_mcp_profile"
        case .deleteMcpProfile: "delete_mcp_profile"
        case .createAgentPolicy: "create_agent_policy"
        case .updateAgentPolicy: "update_agent_policy"
        case .deleteAgentPolicy: "delete_agent_policy"
        case .createCredential: "create_credential"
        case .readCredentialSecret: "read_credential_secret"
        case .readCredentialOauth2: "read_credential_oauth2"
        case .createOauthProvider: "create_oauth_provider"
        case .updateOauthProvider: "update_oauth_provider"
        case .deleteOauthProvider: "delete_oauth_provider"
        case .startOauthConnection: "start_oauth_connection"
        case .confirmOauthConnection: "confirm_oauth_connection"
        case .completeOauthConnection: "complete_oauth_connection"
        case .startAgentAuthSecretInput: "start_agent_auth_secret_input"
        case .createAgentAuthConnection: "create_agent_auth_connection"
        case .updateAgentAuthConnection: "update_agent_auth_connection"
        case .deleteAgentAuthConnection: "delete_agent_auth_connection"
        case .updateAgentAuthApp: "update_agent_auth_app"
        case .deleteAgentAuthApp: "delete_agent_auth_app"
        case .createAgentAuthAppInstallation: "create_agent_auth_app_installation"
        case .deleteAgentAuthAppInstallation: "delete_agent_auth_app_installation"
        case .createAgentAuthOidcIntegration: "create_agent_auth_oidc_integration"
        case .updateAgentAuthOidcIntegration: "update_agent_auth_oidc_integration"
        case .deleteAgentAuthOidcIntegration: "delete_agent_auth_oidc_integration"
        case .createAgentAuthOutboundIdentity: "create_agent_auth_outbound_identity"
        case .updateAgentAuthOutboundIdentity: "update_agent_auth_outbound_identity"
        case .deleteAgentAuthOutboundIdentity: "delete_agent_auth_outbound_identity"
        case .issueAgentAuthOutboundIdentityToken: "issue_agent_auth_outbound_identity_token"
        case .exchangeAgentAuthOutboundIdentityToken: "exchange_agent_auth_outbound_identity_token"
        case .updateAgentAuthSettings: "update_agent_auth_settings"
        case .resolveAgentAuthAgent: "resolve_agent_auth_agent"
        case .linkAgentAuthPrincipalIdentity: "link_agent_auth_principal_identity"
        case .unlinkAgentAuthPrincipalIdentity: "unlink_agent_auth_principal_identity"
        case .createAgentAuthApp: "create_agent_auth_app"
        case .createDeploymentsGithubRepository: "create_deployments_github_repository"
        case .mintAgentAccessToken: "mint_agent_access_token"
        case .exchangeWorkloadToken: "exchange_workload_token"
        case .accessResourceWithOversight: "access_resource_with_oversight"
        case .createChannelSubscription: "create_channel_subscription"
        case .deleteChannelSubscription: "delete_channel_subscription"
        case .createTool: "create_tool"
        case .updateTool: "update_tool"
        case .deleteTool: "delete_tool"
        case .createConnection: "create_connection"
        case .updateConnection: "update_connection"
        case .deleteConnection: "delete_connection"
        case .createMcpVendorSettings: "create_mcp_vendor_settings"
        case .updateMcpVendorSettings: "update_mcp_vendor_settings"
        case .deleteMcpVendorSettings: "delete_mcp_vendor_settings"
        case .createEvaluator: "create_evaluator"
        case .updateEvaluator: "update_evaluator"
        case .deleteEvaluator: "delete_evaluator"
        case .bulkDeleteEvaluators: "bulk_delete_evaluators"
        case .testEvaluator: "test_evaluator"
        case .upsertFeatureDefaultModel: "upsert_feature_default_model"
        case .deleteFeatureDefaultModel: "delete_feature_default_model"
        case .upsertFeatureDisabledModel: "upsert_feature_disabled_model"
        case .deleteFeatureDisabledModel: "delete_feature_disabled_model"
        case .createFleetWebhook: "create_fleet_webhook"
        case .updateFleetWebhook: "update_fleet_webhook"
        case .deleteFleetWebhook: "delete_fleet_webhook"
        case .testFleetWebhook: "test_fleet_webhook"
        case .createWebhookDestination: "create_webhook_destination"
        case .updateWebhookDestination: "update_webhook_destination"
        case .deleteWebhookDestination: "delete_webhook_destination"
        case .testWebhookDestination: "test_webhook_destination"
        case .createCommit: "create_commit"
        case .createHubEnvironment: "create_hub_environment"
        case .updateHubEnvironment: "update_hub_environment"
        case .deleteHubEnvironment: "delete_hub_environment"
        case .createDirectoryCommit: "create_directory_commit"
        case .deleteDirectory: "delete_directory"
        case .createGatewayPolicy: "create_gateway_policy"
        case .updateGatewayPolicy: "update_gateway_policy"
        case .deleteGatewayPolicy: "delete_gateway_policy"
        case .connectGatewayVendorAdminKey: "connect_gateway_vendor_admin_key"
        case .disconnectGatewayVendorAdminKey: "disconnect_gateway_vendor_admin_key"
        case .invokeGateway: "invoke_gateway"
        case .purchasePrepaidGatewayProviderCredits: "purchase_prepaid_gateway_provider_credits"
        case .createSandboxProxyProfile: "create_sandbox_proxy_profile"
        case .updateSandboxProxyProfile: "update_sandbox_proxy_profile"
        case .deleteSandboxProxyProfile: "delete_sandbox_proxy_profile"
        case .createSandboxPolicy: "create_sandbox_policy"
        case .updateSandboxPolicy: "update_sandbox_policy"
        case .deleteSandboxPolicy: "delete_sandbox_policy"
        case .createComputerEnvironment: "create_computer_environment"
        case .updateComputerEnvironment: "update_computer_environment"
        case .archiveComputerEnvironment: "archive_computer_environment"
        case .updateFleetFeedback: "update_fleet_feedback"
        case .deleteFleetFeedback: "delete_fleet_feedback"
        case .triggerFleetManagedToolsMigration: "trigger_fleet_managed_tools_migration"
        case .listSandboxClaims: "list_sandbox_claims"
        case .getSandboxClaim: "get_sandbox_claim"
        case .getSandboxClaimStatus: "get_sandbox_claim_status"
        case .createSandboxClaim: "create_sandbox_claim"
        case .updateSandboxClaim: "update_sandbox_claim"
        case .deleteSandboxClaim: "delete_sandbox_claim"
        case .batchDeleteSandboxClaims: "batch_delete_sandbox_claims"
        case .startSandboxClaim: "start_sandbox_claim"
        case .stopSandboxClaim: "stop_sandbox_claim"
        case .generateSandboxServiceUrl: "generate_sandbox_service_url"
        case .generateSandboxDownloadUrl: "generate_sandbox_download_url"
        case .captureSandboxSnapshot: "capture_sandbox_snapshot"
        case .listSandboxSnapshots: "list_sandbox_snapshots"
        case .getSandboxSnapshot: "get_sandbox_snapshot"
        case .createSandboxSnapshot: "create_sandbox_snapshot"
        case .tagSandboxSnapshot: "tag_sandbox_snapshot"
        case .deleteSandboxSnapshot: "delete_sandbox_snapshot"
        case .listSandboxVolumes: "list_sandbox_volumes"
        case .getSandboxVolume: "get_sandbox_volume"
        case .createSandboxVolume: "create_sandbox_volume"
        case .cloneSandboxVolume: "clone_sandbox_volume"
        case .updateSandboxVolume: "update_sandbox_volume"
        case .deleteSandboxVolume: "delete_sandbox_volume"
        case .listSandboxRegistries: "list_sandbox_registries"
        case .getSandboxRegistry: "get_sandbox_registry"
        case .createSandboxRegistry: "create_sandbox_registry"
        case .updateSandboxRegistry: "update_sandbox_registry"
        case .deleteSandboxRegistry: "delete_sandbox_registry"
        case .listSandboxFunctions: "list_sandbox_functions"
        case .getSandboxFunction: "get_sandbox_function"
        case .createSandboxFunction: "create_sandbox_function"
        case .updateSandboxFunction: "update_sandbox_function"
        case .deploySandboxFunction: "deploy_sandbox_function"
        case .deleteSandboxFunction: "delete_sandbox_function"
        case .generateSandboxFunctionToken: "generate_sandbox_function_token"
        case .getSandboxFunctionLogs: "get_sandbox_function_logs"
        case .activateSandboxCluster: "activate_sandbox_cluster"
        case .cordonSandboxCluster: "cordon_sandbox_cluster"
        case .retireSandboxCluster: "retire_sandbox_cluster"
        case .updateSandboxClusterVolumeUuid: "update_sandbox_cluster_volume_uuid"
        case .updateSandboxRecreateRefusal: "update_sandbox_recreate_refusal"
        case .mapSandboxWorkspaceCluster: "map_sandbox_workspace_cluster"
        case .unmapSandboxWorkspaceCluster: "unmap_sandbox_workspace_cluster"
        case .registerSandboxCluster: "register_sandbox_cluster"
        case .rotateSandboxClusterSecret: "rotate_sandbox_cluster_secret"
        case .finishSandboxClusterRotation: "finish_sandbox_cluster_rotation"
        case .setSandboxClusterDefault: "set_sandbox_cluster_default"
        case .forgetSandboxCluster: "forget_sandbox_cluster"
        case .createDataPlane: "create_data_plane"
        case .deleteDataPlane: "delete_data_plane"
        case .updateDataPlane: "update_data_plane"
        case .createAnnotationQueue: "create_annotation_queue"
        case .populateAnnotationQueue: "populate_annotation_queue"
        case .deleteAnnotationQueue: "delete_annotation_queue"
        case .deleteAnnotationQueues: "delete_annotation_queues"
        case .updateAnnotationQueue: "update_annotation_queue"
        case .addRunsToAnnotationQueue: "add_runs_to_annotation_queue"
        case .exportAnnotationQueue: "export_annotation_queue"
        case .updateAnnotationQueueRun: "update_annotation_queue_run"
        case .deleteAnnotationQueueRun: "delete_annotation_queue_run"
        case .deleteAnnotationQueueRuns: "delete_annotation_queue_runs"
        case .createAnnotationQueueRunStatus: "create_annotation_queue_run_status"
        case .createAnnotationQueueItemStatus: "create_annotation_queue_item_status"
        case .login: "login"
        case .sendSsoEmailConfirmation: "send_sso_email_confirmation"
        case .confirmSsoUserEmail: "confirm_sso_user_email"
        case .provisionSsoUser: "provision_sso_user"
        case .executeCustomCode: "execute_custom_code"
        case .generateDataset: "generate_dataset"
        case .evaluateExperiment: "evaluate_experiment"
        case .createFeedback: "create_feedback"
        case .createFeedbackFormula: "create_feedback_formula"
        case .updateFeedbackFormula: "update_feedback_formula"
        case .deleteFeedbackFormula: "delete_feedback_formula"
        case .createFeedbackConfig: "create_feedback_config"
        case .updateFeedbackConfig: "update_feedback_config"
        case .deleteFeedbackConfig: "delete_feedback_config"
        case .invalidateMcpToolsCache: "invalidate_mcp_tools_cache"
        case .mcpProxy: "mcp_proxy"
        case .createOnboardingState: "create_onboarding_state"
        case .updateOnboardingState: "update_onboarding_state"
        case .createOrganization: "create_organization"
        case .deleteOrganization: "delete_organization"
        case .deletePendingOrganizationInvite: "delete_pending_organization_invite"
        case .claimPendingOrganizationInvite: "claim_pending_organization_invite"
        case .createPlaygroundSettings: "create_playground_settings"
        case .updatePlaygroundSettings: "update_playground_settings"
        case .deletePlaygroundSettings: "delete_playground_settings"
        case .createServiceAccount: "create_service_account"
        case .updateServiceAccount: "update_service_account"
        case .deleteServiceAccount: "delete_service_account"
        case .createTenant: "create_tenant"
        case .createFilterView: "create_filter_view"
        case .updateFilterView: "update_filter_view"
        case .renameFilterView: "rename_filter_view"
        case .deleteFilterView: "delete_filter_view"
        case .createRedactionRule: "create_redaction_rule"
        case .updateRedactionRule: "update_redaction_rule"
        case .deleteRedactionRule: "delete_redaction_rule"
        case .updateRedactionSettings: "update_redaction_settings"
        case .createInsightsJob: "create_insights_job"
        case .createInsightsJobConfig: "create_insights_job_config"
        case .updateInsightsJobConfig: "update_insights_job_config"
        case .deleteInsightsJobConfig: "delete_insights_job_config"
        case .updateInsightsJob: "update_insights_job"
        case .deleteInsightsJob: "delete_insights_job"
        case .readCharts: "read_charts"
        case .readChartPreview: "read_chart_preview"
        case .readChart: "read_chart"
        case .readChartSection: "read_chart_section"
        case .validateExample: "validate_example"
        case .validateExamples: "validate_examples"
        case .readSharedDelta: "read_shared_delta"
        case .readSharedDeltaStream: "read_shared_delta_stream"
        case .generateSharedDatasetQuery: "generate_shared_dataset_query"
        case .generateRunsQuery: "generate_runs_query"
        case .readTracingDashboard: "read_tracing_dashboard"
        case .generateInsightsJobConfig: "generate_insights_job_config"
        case .readDatasetDelta: "read_dataset_delta"
        case .deletePendingWorkspaceInvite: "delete_pending_workspace_invite"
        case .claimPendingWorkspaceInvite: "claim_pending_workspace_invite"
        case .listAnnotationQueues: "list_annotation_queues"
        case .getAnnotationQueue: "get_annotation_queue"
        case .getAnnotationQueueRuns: "get_annotation_queue_runs"
        case .getAnnotationQueueRun: "get_annotation_queue_run"
        case .getAnnotationQueuesForRun: "get_annotation_queues_for_run"
        case .getAnnotationQueueSize: "get_annotation_queue_size"
        case .getAnnotationQueueArchivedSize: "get_annotation_queue_archived_size"
        case .getAnnotationQueueTotalSize: "get_annotation_queue_total_size"
        case .resolveAnnotationQueueRun: "resolve_annotation_queue_run"
        case .getAuditLogs: "get_audit_logs"
        case .getSsoSettings: "get_sso_settings"
        case .listBulkExports: "list_bulk_exports"
        case .listBulkExportDestinations: "list_bulk_export_destinations"
        case .getBulkExport: "get_bulk_export"
        case .getBulkExportRuns: "get_bulk_export_runs"
        case .getBulkExportRun: "get_bulk_export_run"
        case .getBulkExportRunsFiltered: "get_bulk_export_runs_filtered"
        case .listChartSections: "list_chart_sections"
        case .getDatasetVersions: "get_dataset_versions"
        case .diffDatasetVersions: "diff_dataset_versions"
        case .getDatasetVersion: "get_dataset_version"
        case .readDatasetShareState: "read_dataset_share_state"
        case .countExamples: "count_examples"
        case .listFeedbackFormulas: "list_feedback_formulas"
        case .getFeedbackFormula: "get_feedback_formula"
        case .listFeedbackConfigs: "list_feedback_configs"
        case .getMcpTools: "get_mcp_tools"
        case .mcpProxyGet: "mcp_proxy_get"
        case .getOnboardingState: "get_onboarding_state"
        case .readModelPriceMap: "read_model_price_map"
        case .listOrganizations: "list_organizations"
        case .getOrganizationInfo: "get_organization_info"
        case .getOrganizationBillingInfo: "get_organization_billing_info"
        case .getOrgDashboard: "get_org_dashboard"
        case .getCompanyInfo: "get_company_info"
        case .listOrganizationRoles: "list_organization_roles"
        case .listPermissions: "list_permissions"
        case .listPendingOrganizationInvites: "list_pending_organization_invites"
        case .listOrgMembers: "list_org_members"
        case .getOrgUsage: "get_org_usage"
        case .getGranularUsageTraces: "get_granular_usage_traces"
        case .exportGranularUsageTracesCsv: "export_granular_usage_traces_csv"
        case .getGranularUsageDeployments: "get_granular_usage_deployments"
        case .exportGranularUsageDeploymentsCsv: "export_granular_usage_deployments_csv"
        case .exportUsageBackfillCsv: "export_usage_backfill_csv"
        case .getLoginMethods: "get_login_methods"
        case .getSsoSettingsCurrent: "get_sso_settings_current"
        case .listOrgServiceKeys: "list_org_service_keys"
        case .listOrgPersonalAccessTokens: "list_org_personal_access_tokens"
        case .listAllOrgPersonalAccessTokens: "list_all_org_personal_access_tokens"
        case .listServiceAccounts: "list_service_accounts"
        case .getServiceAccount: "get_service_account"
        case .listFilterViews: "list_filter_views"
        case .getFilterView: "get_filter_view"
        case .listInsightsJobs: "list_insights_jobs"
        case .listInsightsJobConfigs: "list_insights_job_configs"
        case .getInsightsJob: "get_insights_job"
        case .getInsightsJobRuns: "get_insights_job_runs"
        case .getRunCluster: "get_run_cluster"
        case .getUsageLimits: "get_usage_limits"
        case .getOrgUsageLimits: "get_org_usage_limits"
        case .listWorkspaces: "list_workspaces"
        case .listPendingWorkspaceInvites: "list_pending_workspace_invites"
        case .getWorkspaceStats: "get_workspace_stats"
        case .listWorkspaceMembers: "list_workspace_members"
        case .getSharedTokens: "get_shared_tokens"
        case .getWorkspaceUsageLimitsInfo: "get_workspace_usage_limits_info"
        case .listTagKeys: "list_tag_keys"
        case .getTagKey: "get_tag_key"
        case .listTagValues: "list_tag_values"
        case .getTagValue: "get_tag_value"
        case .listTags: "list_tags"
        case .listTagsForResource: "list_tags_for_resource"
        case .listTaggings: "list_taggings"
        case .getSharedExamplesCount: "get_shared_examples_count"
        case .listDatasets: "list_datasets"
        case .listDatasetVersions: "list_dataset_versions"
        case .listExamples: "list_examples"
        case .getExample: "get_example"
        case .getExperimentViewOverrides: "get_experiment_view_overrides"
        case .getExperimentViewOverride: "get_experiment_view_override"
        case .getDatasetComparisonView: "get_dataset_comparison_view"
        case .streamDatasetComparisonView: "stream_dataset_comparison_view"
        case .streamFeedbackDelta: "stream_feedback_delta"
        case .readComparativeExperiments: "read_comparative_experiments"
        case .streamGroupedExperiments: "stream_grouped_experiments"
        case .readTracerSession: "read_tracer_session"
        case .getRunUrl: "get_run_url"
        case .queryRun: "query_run"
        case .queryRuns: "query_runs"
        case .batchQueryRuns: "batch_query_runs"
        case .queryTrace: "query_trace"
        case .queryTraces: "query_traces"
        case .queryTraceMessages: "query_trace_messages"
        case .batchQueryTraceMessages: "batch_query_trace_messages"
        case .queryThreadMessages: "query_thread_messages"
        case .querySingleThreadStats: "query_single_thread_stats"
        case .queryThreadStats: "query_thread_stats"
        case .queryThreadTraces: "query_thread_traces"
        case .queryThreads: "query_threads"
        case .listGithubThreadOutcomes: "list_github_thread_outcomes"
        case .queryGithubThreadOutcomes: "query_github_thread_outcomes"
        case .listPairwiseQueues: "list_pairwise_queues"
        case .getPairwiseQueue: "get_pairwise_queue"
        case .listPairwiseEntries: "list_pairwise_entries"
        case .readRun: "read_run"
        case .readRuns: "read_runs"
        case .readExample: "read_example"
        case .readExamples: "read_examples"
        case .readFeedback: "read_feedback"
        case .readFeedbacks: "read_feedbacks"
        case .createLicenseShareLink: "create_license_share_link"
        case .createProvisionedSaasOrg: "create_provisioned_saas_org"
        case .mintSelfHostedLicense: "mint_self_hosted_license"
        case .inviteProvisionedOrgMember: "invite_provisioned_org_member"
        case .createSelfHostedCustomer: "create_self_hosted_customer"
        case .updateSelfHostedCustomer: "update_self_hosted_customer"
        case .updateSelfHostedLicense: "update_self_hosted_license"
        case .getSelfHostedCustomer: "get_self_hosted_customer"
        case .getProvisionedSaasOrg: "get_provisioned_saas_org"
        case .updateProvisionedSaasOrg: "update_provisioned_saas_org"
        case .getEntitlements: "get_entitlements"
        case .updateEntitlements: "update_entitlements"
        case .deleteEntitlements: "delete_entitlements"
        case .createOauthClient: "create_oauth_client"
        case .updateOauthClient: "update_oauth_client"
        case .deleteOauthClient: "delete_oauth_client"
        case .rotateOauthClientSecret: "rotate_oauth_client_secret"
        case .revokeOauthGrant: "revoke_oauth_grant"
        case .createCustomApp: "create_custom_app"
        case .listCustomApps: "list_custom_apps"
        case .updateCustomApp: "update_custom_app"
        case .deleteCustomApp: "delete_custom_app"
        case .bulkDeleteCustomApps: "bulk_delete_custom_apps"
        case .updateCustomAppShare: "update_custom_app_share"
        case .updateCustomAppClaim: "update_custom_app_claim"
        case .downloadCustomAppSource: "download_custom_app_source"
        case .createCustomAppEditingCredential: "create_custom_app_editing_credential"
        case .createCustomAppEditingSandbox: "create_custom_app_editing_sandbox"
        case .deleteCustomAppEditingSandbox: "delete_custom_app_editing_sandbox"
        case .createTaskset: "create_taskset"
        case .updateTaskset: "update_taskset"
        case .deleteTaskset: "delete_taskset"
        case .createTasksetVersion: "create_taskset_version"
        case .downloadTasksetBundle: "download_taskset_bundle"
        case .createTasksetTask: "create_taskset_task"
        case .createTasksetTaskVersion: "create_taskset_task_version"
        case .deleteTasksetTask: "delete_taskset_task"
        case .getTasksetTaskFileContent: "get_taskset_task_file_content"
        case .createTasksetWorld: "create_taskset_world"
        case .createTasksetWorldVersion: "create_taskset_world_version"
        case .getTasksetWorldFileContent: "get_taskset_world_file_content"
        case .createTasksetRun: "create_taskset_run"
        case .cancelTasksetRun: "cancel_taskset_run"
        case .uploadTasksetRunArtifacts: "upload_taskset_run_artifacts"
        case .downloadTasksetRunArtifacts: "download_taskset_run_artifacts"
        case .createTasksetBuildReply: "create_taskset_build_reply"
        case .cancelTasksetBuild: "cancel_taskset_build"
        case .resolveTasksetBuildFlag: "resolve_taskset_build_flag"
        case .resolveTasksetBuildBlocker: "resolve_taskset_build_blocker"
        case .createSimulation: "create_simulation"
        case .updateSimulation: "update_simulation"
        case .deleteSimulation: "delete_simulation"
        case .getSimulationFileContent: "get_simulation_file_content"
        case .downloadSimulationBundle: "download_simulation_bundle"
        case .uploadSimulationWorld: "upload_simulation_world"
        case .uploadSimulationAgentServiceGraph: "upload_simulation_agent_service_graph"
        case .uploadSimulationTask: "upload_simulation_task"
        case .deleteSimulationTask: "delete_simulation_task"
        case .createSimulationVersion: "create_simulation_version"
        case .createSimulationBuildReply: "create_simulation_build_reply"
        case .cancelSimulationBuild: "cancel_simulation_build"
        case .resumeSimulationBuild: "resume_simulation_build"
        case .publishSimulationVersion: "publish_simulation_version"
        case .createSimulationRun: "create_simulation_run"
        case .uploadSimulationRunWorld: "upload_simulation_run_world"
        case .uploadSimulationRunAgentServiceGraph: "upload_simulation_run_agent_service_graph"
        case .uploadSimulationRunTask: "upload_simulation_run_task"
        case .deleteSimulationRunTask: "delete_simulation_run_task"
        case .startSimulationRun: "start_simulation_run"
        case .cancelSimulationRun: "cancel_simulation_run"
        case .downloadSimulationRunBundle: "download_simulation_run_bundle"
        case .uploadSimulationRunArtifacts: "upload_simulation_run_artifacts"
        case .downloadSimulationRunArtifacts: "download_simulation_run_artifacts"
        case .createSimulationFlagOrBlocker: "create_simulation_flag_or_blocker"
        case .resolveSimulationFlagOrBlocker: "resolve_simulation_flag_or_blocker"
        case .createRedTeamTarget: "create_red_team_target"
        case .createRedTeamRun: "create_red_team_run"
        case .cancelRedTeamRun: "cancel_red_team_run"
        case .updateRedTeamTarget: "update_red_team_target"
        case .updateRedTeamIssue: "update_red_team_issue"
        case .testRedTeamConnection: "test_red_team_connection"
        case .refreshRedTeamDiscovery: "refresh_red_team_discovery"
        case .testOpGeneric: "test_op_generic"
        case .other(let value): value
        }
    }
}

extension LangSmith.OCSFApi {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case createApiKey
        case deleteApiKey
        case createPersonalAccessToken
        case deletePersonalAccessToken
        case revokePersonalAccessToken
        case reinstatePersonalAccessToken
        case createServiceKey
        case deleteServiceKey
        case updateServiceKey
        case createRole
        case updateRole
        case deleteRole
        case upsertRoleRestriction
        case inviteUserToOrg
        case inviteUsersToOrgBatch
        case addBasicAuthUsersToOrg
        case updateBasicAuthUser
        case deleteOrgPendingMember
        case updateOrgPendingMember
        case deleteOrgMember
        case updateOrgMember
        case createSsoSettings
        case updateSsoSettings
        case deleteSsoSettings
        case updateDefaultSsoProvisionOrganization
        case updateLoginMethods
        case createOidcIntegration
        case updateOidcIntegration
        case deleteOidcIntegration
        case createFederationRule
        case updateFederationRule
        case deleteFederationRule
        case createOidcSsoSettings
        case updateOidcSsoSettings
        case deleteOidcSsoSettings
        case deleteOidcSsoLoginMethod
        case updateSsoLoginProtocol
        case updateOrganizationInfo
        case updateBusinessInfo
        case updatePaymentPlan
        case updatePaymentMethod
        case createPaymentSetupIntent
        case createPaymentCheckoutSession
        case confirmPaymentCheckoutSession
        case createPaymentAccountLink
        case createWorkspace
        case updateWorkspace
        case deleteWorkspace
        case addMemberToWorkspace
        case addMembersToWorkspaceBatch
        case deleteWorkspaceMember
        case updateWorkspaceMember
        case deleteWorkspacePendingMember
        case updateWorkspacePendingMember
        case readWorkspaceEncryptedSecrets
        case readWorkspaceSecrets
        case updateWorkspaceSecrets
        case deleteWorkspaceSecret
        case upsertWorkspaceSecret
        case readOrgEncryptedSecrets
        case updateOrgSecrets
        case unshareEntities
        case upsertSlackAppConfiguration
        case deleteSlackAppConfiguration
        case upsertGithubAppConfiguration
        case updateGithubAppConfiguration
        case deleteGithubAppConfiguration
        case upsertBuiltinOauthApp
        case deleteBuiltinOauthApp
        case upsertGitlabConnection
        case deleteGitlabConnection
        case setTenantHandle
        case createTagKey
        case updateTagKey
        case deleteTagKey
        case createTagValue
        case updateTagValue
        case deleteTagValue
        case createTagging
        case deleteTagging
        case createAgent
        case createAgentEnvironment
        case updateAgent
        case deleteAgent
        case createAgentRuntimeBinding
        case updateAgentRuntime
        case createAgentEnvironmentApiKey
        case deleteAgentEnvironmentApiKey
        case createAgentFederatedLogin
        case deleteAgentFederatedLogin
        case disableAgentEnvironment
        case enableAgentEnvironment
        case createTracerSession
        case updateTracerSession
        case deleteTracerSession
        case deleteTracerSessions
        case listRules
        case deleteRuns
        case shareRun
        case unshareRun
        case shareThread
        case unshareThread
        case createDataset
        case createCsvDataset
        case createExperimentViaUpload
        case createPlaygroundExperiment
        case createComparativeExperiment
        case deleteComparativeExperiment
        case deleteDataset
        case deleteDatasets
        case updateDataset
        case updateDatasetVersion
        case updateDatasetSplits
        case shareDataset
        case unshareDataset
        case cloneDataset
        case downloadDataset
        case createExample
        case createExamples
        case updateExample
        case updateExamples
        case updateExamplesMetadata
        case syncExamples
        case deleteExample
        case deleteExamples
        case createBulkExport
        case cancelBulkExport
        case readBulkExportDestination
        case createBulkExportDestination
        case updateBulkExportDestination
        case deleteBulkExportDestination
        case updateTtlSettings
        case updateWorkspacePatAccessPolicy
        case updateUsageLimit
        case deleteUsageLimit
        case createModelPriceMap
        case updateModelPriceMap
        case deleteModelPriceMap
        case createChart
        case updateChart
        case deleteChart
        case createChartSection
        case updateChartSection
        case deleteChartSection
        case cloneChartSection
        case createOrgChart
        case updateOrgChart
        case deleteOrgChart
        case createOrgChartSection
        case updateOrgChartSection
        case deleteOrgChartSection
        case createPromptWebhook
        case updatePromptWebhook
        case deletePromptWebhook
        case testPromptWebhook
        case createDeployment
        case updateDeployment
        case deleteDeployment
        case cancelDeploymentRuns
        case runDeploymentOnBehalfOf
        case actOnDeploymentOnBehalfOf
        case updateDeploymentRunOnBehalfOf
        case createAccessPolicy
        case deleteAccessPolicy
        case listAccessPolicies
        case readAccessPolicy
        case updateAccessPolicy
        case attachAccessPolicies
        case detachAccessPolicies
        case readRoleAccessPolicies
        case readTeamAccessPolicies
        case createTeam
        case updateTeam
        case deleteTeam
        case addTeamMembers
        case attachTeamAccessPolicy
        case detachTeamAccessPolicy
        case removeTeamMember
        case createTeamWorkspaceGrant
        case updateTeamWorkspaceGrant
        case deleteTeamWorkspaceGrant
        case readUserGroupAccessPolicies
        case createUserGroup
        case updateUserGroup
        case deleteUserGroup
        case addUserGroupMembers
        case attachUserGroupAccessPolicy
        case detachUserGroupAccessPolicy
        case removeUserGroupMember
        case createUserGroupWorkspaceGrant
        case updateUserGroupWorkspaceGrant
        case deleteUserGroupWorkspaceGrant
        case createScimToken
        case updateScimToken
        case deleteScimToken
        case createScimUser
        case updateScimUser
        case deleteScimUser
        case createScimGroup
        case updateScimGroup
        case deleteScimGroup
        case createPromptCanvasQuickAction
        case updatePromptCanvasQuickAction
        case deletePromptCanvasQuickAction
        case createFleetUsageLimit
        case updateFleetUsageLimit
        case deleteFleetUsageLimit
        case updateCredential
        case deleteCredential
        case createExperimentViewOverride
        case updateExperimentViewOverride
        case deleteExperimentViewOverride
        case createAlertRule
        case updateAlertRule
        case deleteAlertRule
        case testAlertRule
        case createForgeConfiguration
        case updateForgeConfiguration
        case deleteForgeConfiguration
        case triggerForgeConfiguration
        case addAnnotationQueueReviewer
        case removeAnnotationQueueReviewer
        case getAnnotationQueueReviewers
        case createCustomView
        case updateCustomView
        case deleteCustomView
        case addItemsToAnnotationQueue
        case deleteAnnotationQueueItem
        case updateAnnotationQueueItem
        case setAnnotationQueueItemFinal
        case clearAnnotationQueueItemFinal
        case updateAnnotationQueueItemReview
        case getAnnotationQueueItemReviews
        case getAnnotationQueueItems
        case submitNpsResponse
        case submitProductFeedback
        case updateTraceFlightScore
        case createResourceGrant
        case updateResourceGrant
        case deleteResourceGrant
        case promoteOrgResource
        case listOrgResources
        case removeOrgResource
        case createApprovalRule
        case updateApprovalRule
        case deleteApprovalRule
        case decideApprovalRequest
        case createSnowflakeInstallation
        case disableSnowflakeInstallation
        case createMcpServer
        case updateMcpServer
        case deleteMcpServer
        case registerMcpServerOauth
        case createMcpCredentialSession
        case invokeMcpServer
        case invokeMcpGateway
        case createMcpGateway
        case updateMcpGateway
        case deleteMcpGateway
        case refreshMcpGatewayTools
        case updateMcpOidcConnection
        case deleteMcpOidcConnection
        case createMcpProfile
        case updateMcpProfile
        case deleteMcpProfile
        case createAgentPolicy
        case updateAgentPolicy
        case deleteAgentPolicy
        case createCredential
        case readCredentialSecret
        case readCredentialOauth2
        case createOauthProvider
        case updateOauthProvider
        case deleteOauthProvider
        case startOauthConnection
        case confirmOauthConnection
        case completeOauthConnection
        case startAgentAuthSecretInput
        case createAgentAuthConnection
        case updateAgentAuthConnection
        case deleteAgentAuthConnection
        case updateAgentAuthApp
        case deleteAgentAuthApp
        case createAgentAuthAppInstallation
        case deleteAgentAuthAppInstallation
        case createAgentAuthOidcIntegration
        case updateAgentAuthOidcIntegration
        case deleteAgentAuthOidcIntegration
        case createAgentAuthOutboundIdentity
        case updateAgentAuthOutboundIdentity
        case deleteAgentAuthOutboundIdentity
        case issueAgentAuthOutboundIdentityToken
        case exchangeAgentAuthOutboundIdentityToken
        case updateAgentAuthSettings
        case resolveAgentAuthAgent
        case linkAgentAuthPrincipalIdentity
        case unlinkAgentAuthPrincipalIdentity
        case createAgentAuthApp
        case createDeploymentsGithubRepository
        case mintAgentAccessToken
        case exchangeWorkloadToken
        case accessResourceWithOversight
        case createChannelSubscription
        case deleteChannelSubscription
        case createTool
        case updateTool
        case deleteTool
        case createConnection
        case updateConnection
        case deleteConnection
        case createMcpVendorSettings
        case updateMcpVendorSettings
        case deleteMcpVendorSettings
        case createEvaluator
        case updateEvaluator
        case deleteEvaluator
        case bulkDeleteEvaluators
        case testEvaluator
        case upsertFeatureDefaultModel
        case deleteFeatureDefaultModel
        case upsertFeatureDisabledModel
        case deleteFeatureDisabledModel
        case createFleetWebhook
        case updateFleetWebhook
        case deleteFleetWebhook
        case testFleetWebhook
        case createWebhookDestination
        case updateWebhookDestination
        case deleteWebhookDestination
        case testWebhookDestination
        case createCommit
        case createHubEnvironment
        case updateHubEnvironment
        case deleteHubEnvironment
        case createDirectoryCommit
        case deleteDirectory
        case createGatewayPolicy
        case updateGatewayPolicy
        case deleteGatewayPolicy
        case connectGatewayVendorAdminKey
        case disconnectGatewayVendorAdminKey
        case invokeGateway
        case purchasePrepaidGatewayProviderCredits
        case createSandboxProxyProfile
        case updateSandboxProxyProfile
        case deleteSandboxProxyProfile
        case createSandboxPolicy
        case updateSandboxPolicy
        case deleteSandboxPolicy
        case createComputerEnvironment
        case updateComputerEnvironment
        case archiveComputerEnvironment
        case updateFleetFeedback
        case deleteFleetFeedback
        case triggerFleetManagedToolsMigration
        case listSandboxClaims
        case getSandboxClaim
        case getSandboxClaimStatus
        case createSandboxClaim
        case updateSandboxClaim
        case deleteSandboxClaim
        case batchDeleteSandboxClaims
        case startSandboxClaim
        case stopSandboxClaim
        case generateSandboxServiceUrl
        case generateSandboxDownloadUrl
        case captureSandboxSnapshot
        case listSandboxSnapshots
        case getSandboxSnapshot
        case createSandboxSnapshot
        case tagSandboxSnapshot
        case deleteSandboxSnapshot
        case listSandboxVolumes
        case getSandboxVolume
        case createSandboxVolume
        case cloneSandboxVolume
        case updateSandboxVolume
        case deleteSandboxVolume
        case listSandboxRegistries
        case getSandboxRegistry
        case createSandboxRegistry
        case updateSandboxRegistry
        case deleteSandboxRegistry
        case listSandboxFunctions
        case getSandboxFunction
        case createSandboxFunction
        case updateSandboxFunction
        case deploySandboxFunction
        case deleteSandboxFunction
        case generateSandboxFunctionToken
        case getSandboxFunctionLogs
        case activateSandboxCluster
        case cordonSandboxCluster
        case retireSandboxCluster
        case updateSandboxClusterVolumeUuid
        case updateSandboxRecreateRefusal
        case mapSandboxWorkspaceCluster
        case unmapSandboxWorkspaceCluster
        case registerSandboxCluster
        case rotateSandboxClusterSecret
        case finishSandboxClusterRotation
        case setSandboxClusterDefault
        case forgetSandboxCluster
        case createDataPlane
        case deleteDataPlane
        case updateDataPlane
        case createAnnotationQueue
        case populateAnnotationQueue
        case deleteAnnotationQueue
        case deleteAnnotationQueues
        case updateAnnotationQueue
        case addRunsToAnnotationQueue
        case exportAnnotationQueue
        case updateAnnotationQueueRun
        case deleteAnnotationQueueRun
        case deleteAnnotationQueueRuns
        case createAnnotationQueueRunStatus
        case createAnnotationQueueItemStatus
        case login
        case sendSsoEmailConfirmation
        case confirmSsoUserEmail
        case provisionSsoUser
        case executeCustomCode
        case generateDataset
        case evaluateExperiment
        case createFeedback
        case createFeedbackFormula
        case updateFeedbackFormula
        case deleteFeedbackFormula
        case createFeedbackConfig
        case updateFeedbackConfig
        case deleteFeedbackConfig
        case invalidateMcpToolsCache
        case mcpProxy
        case createOnboardingState
        case updateOnboardingState
        case createOrganization
        case deleteOrganization
        case deletePendingOrganizationInvite
        case claimPendingOrganizationInvite
        case createPlaygroundSettings
        case updatePlaygroundSettings
        case deletePlaygroundSettings
        case createServiceAccount
        case updateServiceAccount
        case deleteServiceAccount
        case createTenant
        case createFilterView
        case updateFilterView
        case renameFilterView
        case deleteFilterView
        case createRedactionRule
        case updateRedactionRule
        case deleteRedactionRule
        case updateRedactionSettings
        case createInsightsJob
        case createInsightsJobConfig
        case updateInsightsJobConfig
        case deleteInsightsJobConfig
        case updateInsightsJob
        case deleteInsightsJob
        case readCharts
        case readChartPreview
        case readChart
        case readChartSection
        case validateExample
        case validateExamples
        case readSharedDelta
        case readSharedDeltaStream
        case generateSharedDatasetQuery
        case generateRunsQuery
        case readTracingDashboard
        case generateInsightsJobConfig
        case readDatasetDelta
        case deletePendingWorkspaceInvite
        case claimPendingWorkspaceInvite
        case listAnnotationQueues
        case getAnnotationQueue
        case getAnnotationQueueRuns
        case getAnnotationQueueRun
        case getAnnotationQueuesForRun
        case getAnnotationQueueSize
        case getAnnotationQueueArchivedSize
        case getAnnotationQueueTotalSize
        case resolveAnnotationQueueRun
        case getAuditLogs
        case getSsoSettings
        case listBulkExports
        case listBulkExportDestinations
        case getBulkExport
        case getBulkExportRuns
        case getBulkExportRun
        case getBulkExportRunsFiltered
        case listChartSections
        case getDatasetVersions
        case diffDatasetVersions
        case getDatasetVersion
        case readDatasetShareState
        case countExamples
        case listFeedbackFormulas
        case getFeedbackFormula
        case listFeedbackConfigs
        case getMcpTools
        case mcpProxyGet
        case getOnboardingState
        case readModelPriceMap
        case listOrganizations
        case getOrganizationInfo
        case getOrganizationBillingInfo
        case getOrgDashboard
        case getCompanyInfo
        case listOrganizationRoles
        case listPermissions
        case listPendingOrganizationInvites
        case listOrgMembers
        case getOrgUsage
        case getGranularUsageTraces
        case exportGranularUsageTracesCsv
        case getGranularUsageDeployments
        case exportGranularUsageDeploymentsCsv
        case exportUsageBackfillCsv
        case getLoginMethods
        case getSsoSettingsCurrent
        case listOrgServiceKeys
        case listOrgPersonalAccessTokens
        case listAllOrgPersonalAccessTokens
        case listServiceAccounts
        case getServiceAccount
        case listFilterViews
        case getFilterView
        case listInsightsJobs
        case listInsightsJobConfigs
        case getInsightsJob
        case getInsightsJobRuns
        case getRunCluster
        case getUsageLimits
        case getOrgUsageLimits
        case listWorkspaces
        case listPendingWorkspaceInvites
        case getWorkspaceStats
        case listWorkspaceMembers
        case getSharedTokens
        case getWorkspaceUsageLimitsInfo
        case listTagKeys
        case getTagKey
        case listTagValues
        case getTagValue
        case listTags
        case listTagsForResource
        case listTaggings
        case getSharedExamplesCount
        case listDatasets
        case listDatasetVersions
        case listExamples
        case getExample
        case getExperimentViewOverrides
        case getExperimentViewOverride
        case getDatasetComparisonView
        case streamDatasetComparisonView
        case streamFeedbackDelta
        case readComparativeExperiments
        case streamGroupedExperiments
        case readTracerSession
        case getRunUrl
        case queryRun
        case queryRuns
        case batchQueryRuns
        case queryTrace
        case queryTraces
        case queryTraceMessages
        case batchQueryTraceMessages
        case queryThreadMessages
        case querySingleThreadStats
        case queryThreadStats
        case queryThreadTraces
        case queryThreads
        case listGithubThreadOutcomes
        case queryGithubThreadOutcomes
        case listPairwiseQueues
        case getPairwiseQueue
        case listPairwiseEntries
        case readRun
        case readRuns
        case readExample
        case readExamples
        case readFeedback
        case readFeedbacks
        case createLicenseShareLink
        case createProvisionedSaasOrg
        case mintSelfHostedLicense
        case inviteProvisionedOrgMember
        case createSelfHostedCustomer
        case updateSelfHostedCustomer
        case updateSelfHostedLicense
        case getSelfHostedCustomer
        case getProvisionedSaasOrg
        case updateProvisionedSaasOrg
        case getEntitlements
        case updateEntitlements
        case deleteEntitlements
        case createOauthClient
        case updateOauthClient
        case deleteOauthClient
        case rotateOauthClientSecret
        case revokeOauthGrant
        case createCustomApp
        case listCustomApps
        case updateCustomApp
        case deleteCustomApp
        case bulkDeleteCustomApps
        case updateCustomAppShare
        case updateCustomAppClaim
        case downloadCustomAppSource
        case createCustomAppEditingCredential
        case createCustomAppEditingSandbox
        case deleteCustomAppEditingSandbox
        case createTaskset
        case updateTaskset
        case deleteTaskset
        case createTasksetVersion
        case downloadTasksetBundle
        case createTasksetTask
        case createTasksetTaskVersion
        case deleteTasksetTask
        case getTasksetTaskFileContent
        case createTasksetWorld
        case createTasksetWorldVersion
        case getTasksetWorldFileContent
        case createTasksetRun
        case cancelTasksetRun
        case uploadTasksetRunArtifacts
        case downloadTasksetRunArtifacts
        case createTasksetBuildReply
        case cancelTasksetBuild
        case resolveTasksetBuildFlag
        case resolveTasksetBuildBlocker
        case createSimulation
        case updateSimulation
        case deleteSimulation
        case getSimulationFileContent
        case downloadSimulationBundle
        case uploadSimulationWorld
        case uploadSimulationAgentServiceGraph
        case uploadSimulationTask
        case deleteSimulationTask
        case createSimulationVersion
        case createSimulationBuildReply
        case cancelSimulationBuild
        case resumeSimulationBuild
        case publishSimulationVersion
        case createSimulationRun
        case uploadSimulationRunWorld
        case uploadSimulationRunAgentServiceGraph
        case uploadSimulationRunTask
        case deleteSimulationRunTask
        case startSimulationRun
        case cancelSimulationRun
        case downloadSimulationRunBundle
        case uploadSimulationRunArtifacts
        case downloadSimulationRunArtifacts
        case createSimulationFlagOrBlocker
        case resolveSimulationFlagOrBlocker
        case createRedTeamTarget
        case createRedTeamRun
        case cancelRedTeamRun
        case updateRedTeamTarget
        case updateRedTeamIssue
        case testRedTeamConnection
        case refreshRedTeamDiscovery
        case testOpGeneric
        case other(String)
    }
}
