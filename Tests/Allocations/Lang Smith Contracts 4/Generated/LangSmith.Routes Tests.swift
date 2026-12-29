#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Lang_Smith_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("LangSmithContracts4.V1.Platform.Alerts.GetQuery.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Alerts.GetQuery.route) }
            Self.record("LangSmithContracts4.V1.Platform.Alerts.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Alerts.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.Alerts.Test.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Alerts.Test.route) }
            Self.record("LangSmithContracts4.V1.Platform.Alerts.GetSessionId.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Alerts.GetSessionId.route) }
            Self.record("LangSmithContracts4.V1.Platform.Alerts.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Alerts.Update.route) }
            Self.record("LangSmithContracts4.V1.Platform.Alerts.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Alerts.Delete.route) }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Count.Get.route", expected: 4) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Count.Get.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Delete.Run.route", expected: 4) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Delete.Run.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals.Replace.route", expected: 5) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals.Replace.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals.Delete.route", expected: 5) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Finals.Delete.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Placement.Get.route", expected: 5) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Placement.Get.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews.Get.route", expected: 5) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews.Get.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews.Replace.route", expected: 5) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Reviews.Replace.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Status.route", expected: 4) { Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Status.route) }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Items.List.route", expected: 4) { Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Create.route", expected: 4) { Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Update.route", expected: 4) { Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Items.Update.route) }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.List.route", expected: 4) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.List.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Create.route", expected: 4) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Create.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Delete.route", expected: 4) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.AnnotationQueues.Reviewers.Delete.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Datasets.Examples.Delete.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.Examples.Delete.Run.route) }
            Self.record("LangSmithContracts4.V1.Platform.Datasets.Examples.Metadata.Update.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.Examples.Metadata.Update.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Datasets.Examples.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.Examples.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.Datasets.Examples.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.Examples.Update.route) }
            Self.record("LangSmithContracts4.V1.Platform.Datasets.Examples.DeleteExampleId.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.Examples.DeleteExampleId.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.List.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.List.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Create.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Create.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Get.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Get.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Update.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Update.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Delete.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Delete.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Evaluators.Spend.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Evaluators.Spend.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Evaluators.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Evaluators.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.Evaluators.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Evaluators.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.Evaluators.DeleteQuery.route", expected: 4) { Benchmark.consume(LangSmithContracts4.V1.Platform.Evaluators.DeleteQuery.route) }
            Self.record("LangSmithContracts4.V1.Platform.Evaluators.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Evaluators.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Evaluators.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Evaluators.Update.route) }
            Self.record("LangSmithContracts4.V1.Platform.Evaluators.DeleteEvaluatorId.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Evaluators.DeleteEvaluatorId.route) }
            Self.record("LangSmithContracts4.V1.Platform.Features.DefaultModel.Replace.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Features.DefaultModel.Replace.route) }
            Self.record("LangSmithContracts4.V1.Platform.Features.DefaultModel.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Features.DefaultModel.Delete.route) }
            Self.record("LangSmithContracts4.V1.Platform.Features.DisabledModels.Replace.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Features.DisabledModels.Replace.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Features.DisabledModels.Delete.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Features.DisabledModels.Delete.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Features.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Features.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.GatewayPolicies.Search.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.GatewayPolicies.Search.Run.route) }
            Self.record("LangSmithContracts4.V1.Platform.GatewayPolicies.List.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.GatewayPolicies.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.GatewayPolicies.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.GatewayPolicies.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.GatewayPolicies.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.GatewayPolicies.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.GatewayPolicies.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.GatewayPolicies.Update.route) }
            Self.record("LangSmithContracts4.V1.Platform.GatewayPolicies.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.GatewayPolicies.Delete.route) }
            Self.record("LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Create.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Create.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Delete.route) }
            Self.record("LangSmithContracts4.V1.Platform.Hub.Repos.Files.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Hub.Repos.Files.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Hub.Repos.Files.Replace.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Hub.Repos.Files.Replace.route) }
            Self.record("LangSmithContracts4.V1.Platform.Issues.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Issues.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.Issues.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Issues.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Issues.Views.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Issues.Views.route) }
            Self.record("LangSmithContracts4.V1.Platform.IssuesAgent.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.IssuesAgent.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.McpVendors.Account.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.McpVendors.Account.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.McpVendors.McpServers.List.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.McpVendors.McpServers.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.McpVendors.Settings.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.McpVendors.Settings.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.McpVendors.Settings.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.McpVendors.Settings.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.McpVendors.Settings.Replace.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.McpVendors.Settings.Replace.route) }
            Self.record("LangSmithContracts4.V1.Platform.McpVendors.Settings.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.McpVendors.Settings.Delete.route) }
            Self.record("LangSmithContracts4.V1.Platform.McpVendors.Tools.List.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.McpVendors.Tools.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.McpVendors.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.McpVendors.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.McpVendors.GetVendorSlug.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.McpVendors.GetVendorSlug.route) }
            Self.record("LangSmithContracts4.V1.Platform.Oauth.AuthorizedApps.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Oauth.AuthorizedApps.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.Oauth.AuthorizedApps.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Oauth.AuthorizedApps.Delete.route) }
            Self.record("LangSmithContracts4.V1.Platform.Oauth.Clients.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Oauth.Clients.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Oauth.Clients.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Oauth.Clients.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.Oauth.Clients.GetId.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Oauth.Clients.GetId.route) }
            Self.record("LangSmithContracts4.V1.Platform.Oauth.Clients.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Oauth.Clients.Update.route) }
            Self.record("LangSmithContracts4.V1.Platform.Oauth.Clients.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Oauth.Clients.Delete.route) }
            Self.record("LangSmithContracts4.V1.Platform.Oauth.Clients.RotateSecret.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Oauth.Clients.RotateSecret.route) }
            Self.record("LangSmithContracts4.V1.Platform.Ops.Backfills.Restart.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Ops.Backfills.Restart.Run.route) }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Roles.AccessPolicies.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Roles.AccessPolicies.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Get.route", expected: 2) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Get.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Create.route", expected: 2) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Create.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.GetAccessPolicyId.route", expected: 2) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.GetAccessPolicyId.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Update.route", expected: 2) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Update.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Delete.route", expected: 2) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.AccessPolicies.Delete.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.Info.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.Info.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.Members.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.Members.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Create.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Create.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Delete.route", expected: 5) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.Roles.AccessPolicies.Delete.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Create.route", expected: 2) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Create.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Update.route", expected: 2) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Update.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Delete.route", expected: 2) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Delete.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.List.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.List.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Create.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Create.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Delete.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.AccessPolicies.Delete.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.List.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.List.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Create.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Create.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Delete.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Members.Delete.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.WorkspaceMembers.List.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.WorkspaceMembers.List.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.List.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.List.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Create.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Create.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Get.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Get.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Update.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Update.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Delete.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Workspaces.Delete.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Create.route", expected: 2) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Create.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Update.route", expected: 2) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Update.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Delete.route", expected: 2) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Orgs.Current.UserGroups.Delete.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.ProductFeedbacks.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.ProductFeedbacks.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.ProductFeedbacks.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.ProductFeedbacks.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.AgentVersions.List.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.AgentVersions.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Overview.Update.route", expected: 3) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Overview.Update.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Webhooks.RollSecret.route", expected: 4) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Webhooks.RollSecret.route)
            }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Update.route) }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.IssuesAgent.Delete.route) }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.Issues.Views.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.Issues.Views.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.Users.List.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.Users.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.Users.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.Users.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.Users.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.Users.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Sessions.Users.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Platform.Sessions.Users.Update.route) }
            Self.record("LangSmithContracts4.V1.Platform.Tools.Id.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Tools.Id.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Tools.Id.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Tools.Id.Update.route) }
            Self.record("LangSmithContracts4.V1.Platform.Tools.Id.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Tools.Id.Delete.route) }
            Self.record("LangSmithContracts4.V1.Platform.Tools.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Tools.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.Tools.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Tools.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.Tools.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Tools.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.Tools.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Tools.Update.route) }
            Self.record("LangSmithContracts4.V1.Platform.Tools.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.Tools.Delete.route) }
            Self.record("LangSmithContracts4.V1.Platform.TracingViews.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.TracingViews.List.route) }
            Self.record("LangSmithContracts4.V1.Platform.TracingViews.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.TracingViews.Create.route) }
            Self.record("LangSmithContracts4.V1.Platform.TracingViews.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.TracingViews.Get.route) }
            Self.record("LangSmithContracts4.V1.Platform.TracingViews.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.TracingViews.Update.route) }
            Self.record("LangSmithContracts4.V1.Platform.TracingViews.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Platform.TracingViews.Delete.route) }
            Self.record("LangSmithContracts4.V1.AgentBuilder.Integrations.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.AgentBuilder.Integrations.Get.route) }
            Self.record("LangSmithContracts4.V1.AgentBuilder.Integrations.Replace.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.AgentBuilder.Integrations.Replace.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Agents.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Agents.List.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Agents.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Agents.Get.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Orgs.Tenants.List.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Orgs.Tenants.List.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Orgs.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Orgs.List.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Secrets.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Secrets.List.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Secrets.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Secrets.Create.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Secrets.Replace.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Secrets.Replace.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Secrets.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Secrets.Delete.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Tenants.Users.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Tenants.Users.Get.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Threads.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Threads.List.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Threads.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Threads.Create.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Threads.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Threads.Get.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Threads.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Threads.Update.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Threads.SandboxActivation.route", expected: 3) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Threads.SandboxActivation.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("LangSmithContracts4.V1.Fleet.Usage.Agents.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Usage.Agents.List.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Usage.Users.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Usage.Users.List.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Users.Current.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Users.Current.Get.route) }
            Self.record("LangSmithContracts4.V1.Fleet.Users.List.route", expected: 2) { Benchmark.consume(LangSmithContracts4.V1.Fleet.Users.List.route) }
        }
    }
#endif
