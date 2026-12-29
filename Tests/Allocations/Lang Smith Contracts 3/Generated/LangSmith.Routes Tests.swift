#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Lang_Smith_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("LangSmithContracts3.V1.BulkExports.Destinations.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.Destinations.List.route) }
            Self.record("LangSmithContracts3.V1.BulkExports.Destinations.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.Destinations.Create.route) }
            Self.record("LangSmithContracts3.V1.BulkExports.Destinations.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.Destinations.Get.route) }
            Self.record("LangSmithContracts3.V1.BulkExports.Destinations.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.Destinations.Update.route) }
            Self.record("LangSmithContracts3.V1.BulkExports.Destinations.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.Destinations.Delete.route) }
            Self.record("LangSmithContracts3.V1.BulkExports.Runs.ListQuery.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.Runs.ListQuery.route) }
            Self.record("LangSmithContracts3.V1.BulkExports.Runs.ListBulkExportId.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.Runs.ListBulkExportId.route) }
            Self.record("LangSmithContracts3.V1.BulkExports.Runs.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.Runs.Get.route) }
            Self.record("LangSmithContracts3.V1.BulkExports.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.List.route) }
            Self.record("LangSmithContracts3.V1.BulkExports.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.Create.route) }
            Self.record("LangSmithContracts3.V1.BulkExports.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.Get.route) }
            Self.record("LangSmithContracts3.V1.BulkExports.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.BulkExports.Update.route) }
            Self.record("LangSmithContracts3.V1.FeedbackConfigs.List.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.FeedbackConfigs.List.route) }
            Self.record("LangSmithContracts3.V1.FeedbackConfigs.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.FeedbackConfigs.Create.route) }
            Self.record("LangSmithContracts3.V1.FeedbackConfigs.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.FeedbackConfigs.Update.route) }
            Self.record("LangSmithContracts3.V1.FeedbackConfigs.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.FeedbackConfigs.Delete.route) }
            Self.record("LangSmithContracts3.V1.ModelPriceMap.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.ModelPriceMap.List.route) }
            Self.record("LangSmithContracts3.V1.ModelPriceMap.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.ModelPriceMap.Create.route) }
            Self.record("LangSmithContracts3.V1.ModelPriceMap.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.ModelPriceMap.Get.route) }
            Self.record("LangSmithContracts3.V1.ModelPriceMap.Replace.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.ModelPriceMap.Replace.route) }
            Self.record("LangSmithContracts3.V1.ModelPriceMap.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.ModelPriceMap.Delete.route) }
            Self.record("LangSmithContracts3.V1.Prompts.InvokePrompt.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Prompts.InvokePrompt.Run.route) }
            Self.record("LangSmithContracts3.V1.PromptWebhooks.Test.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.PromptWebhooks.Test.Run.route) }
            Self.record("LangSmithContracts3.V1.PromptWebhooks.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.PromptWebhooks.List.route) }
            Self.record("LangSmithContracts3.V1.PromptWebhooks.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.PromptWebhooks.Create.route) }
            Self.record("LangSmithContracts3.V1.PromptWebhooks.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.PromptWebhooks.Get.route) }
            Self.record("LangSmithContracts3.V1.PromptWebhooks.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.PromptWebhooks.Update.route) }
            Self.record("LangSmithContracts3.V1.PromptWebhooks.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.PromptWebhooks.Delete.route) }
            Self.record("LangSmithContracts3.V1.PlaygroundSettings.List.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.PlaygroundSettings.List.route) }
            Self.record("LangSmithContracts3.V1.PlaygroundSettings.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.PlaygroundSettings.Create.route) }
            Self.record("LangSmithContracts3.V1.PlaygroundSettings.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.PlaygroundSettings.Get.route) }
            Self.record("LangSmithContracts3.V1.PlaygroundSettings.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.PlaygroundSettings.Update.route) }
            Self.record("LangSmithContracts3.V1.PlaygroundSettings.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.PlaygroundSettings.Delete.route) }
            Self.record("LangSmithContracts3.V1.Charts.Section.Clone.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Charts.Section.Clone.Run.route) }
            Self.record("LangSmithContracts3.V1.Charts.Section.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Charts.Section.List.route) }
            Self.record("LangSmithContracts3.V1.Charts.Section.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Charts.Section.Create.route) }
            Self.record("LangSmithContracts3.V1.Charts.Section.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Charts.Section.Get.route) }
            Self.record("LangSmithContracts3.V1.Charts.Section.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Charts.Section.Update.route) }
            Self.record("LangSmithContracts3.V1.Charts.Section.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Charts.Section.Delete.route) }
            Self.record("LangSmithContracts3.V1.Charts.Preview.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Charts.Preview.Run.route) }
            Self.record("LangSmithContracts3.V1.Charts.Create.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Charts.Create.Create.route) }
            Self.record("LangSmithContracts3.V1.Charts.CreateCharts.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Charts.CreateCharts.route) }
            Self.record("LangSmithContracts3.V1.Charts.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Charts.Get.route) }
            Self.record("LangSmithContracts3.V1.Charts.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Charts.Update.route) }
            Self.record("LangSmithContracts3.V1.Charts.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Charts.Delete.route) }
            Self.record("LangSmithContracts3.V1.OrgCharts.Section.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.OrgCharts.Section.Get.route) }
            Self.record("LangSmithContracts3.V1.OrgCharts.Section.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.OrgCharts.Section.Create.route) }
            Self.record("LangSmithContracts3.V1.OrgCharts.Section.GetSectionId.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.OrgCharts.Section.GetSectionId.route) }
            Self.record("LangSmithContracts3.V1.OrgCharts.Section.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.OrgCharts.Section.Update.route) }
            Self.record("LangSmithContracts3.V1.OrgCharts.Section.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.OrgCharts.Section.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("LangSmithContracts3.V1.OrgCharts.Preview.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.OrgCharts.Preview.Run.route) }
            Self.record("LangSmithContracts3.V1.OrgCharts.Create.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.OrgCharts.Create.Create.route) }
            Self.record("LangSmithContracts3.V1.OrgCharts.CreateOrgCharts.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.OrgCharts.CreateOrgCharts.route) }
            Self.record("LangSmithContracts3.V1.OrgCharts.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.OrgCharts.Get.route) }
            Self.record("LangSmithContracts3.V1.OrgCharts.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.OrgCharts.Update.route) }
            Self.record("LangSmithContracts3.V1.OrgCharts.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.OrgCharts.Delete.route) }
            Self.record("LangSmithContracts3.V1.Mcp.Tools.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Mcp.Tools.Get.route) }
            Self.record("LangSmithContracts3.V1.Mcp.Tools.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Mcp.Tools.Delete.route) }
            Self.record("LangSmithContracts3.V1.Mcp.Proxy.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Mcp.Proxy.Get.route) }
            Self.record("LangSmithContracts3.V1.Mcp.Proxy.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Mcp.Proxy.Run.route) }
            Self.record("LangSmithContracts3.V1.Login.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Login.Run.route) }
            Self.record("LangSmithContracts3.V1.Sso.EmailVerification.Send.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Sso.EmailVerification.Send.Run.route) }
            Self.record("LangSmithContracts3.V1.Sso.EmailVerification.Status.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Sso.EmailVerification.Status.Run.route) }
            Self.record("LangSmithContracts3.V1.Sso.EmailVerification.Confirm.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Sso.EmailVerification.Confirm.Run.route) }
            Self.record("LangSmithContracts3.V1.Sso.Settings.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Sso.Settings.List.route) }
            Self.record("LangSmithContracts3.V1.Sso.EmailLookup.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Sso.EmailLookup.Run.route) }
            Self.record("LangSmithContracts3.V1.ApiKey.Current.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.ApiKey.Current.List.route) }
            Self.record("LangSmithContracts3.V1.ApiKey.Current.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.ApiKey.Current.Create.route) }
            Self.record("LangSmithContracts3.V1.ApiKey.Current.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.ApiKey.Current.Delete.route) }
            Self.record("LangSmithContracts3.V1.ApiKey.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.ApiKey.List.route) }
            Self.record("LangSmithContracts3.V1.ApiKey.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.ApiKey.Create.route) }
            Self.record("LangSmithContracts3.V1.ApiKey.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.ApiKey.Delete.route) }
            Self.record("LangSmithContracts3.V1.Tenants.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Tenants.List.route) }
            Self.record("LangSmithContracts3.V1.Tenants.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Tenants.Create.route) }
            Self.record("LangSmithContracts3.V1.Me.LsUserId.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Me.LsUserId.Get.route) }
            Self.record("LangSmithContracts3.V1.ServiceAccounts.FederationRules.List.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.ServiceAccounts.FederationRules.List.route) }
            Self.record("LangSmithContracts3.V1.ServiceAccounts.FederationRules.Create.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.ServiceAccounts.FederationRules.Create.route) }
            Self.record("LangSmithContracts3.V1.ServiceAccounts.FederationRules.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.ServiceAccounts.FederationRules.Get.route) }
            Self.record("LangSmithContracts3.V1.ServiceAccounts.FederationRules.Update.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.ServiceAccounts.FederationRules.Update.route) }
            Self.record("LangSmithContracts3.V1.ServiceAccounts.FederationRules.Delete.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.ServiceAccounts.FederationRules.Delete.route) }
            Self.record("LangSmithContracts3.V1.ServiceAccounts.List.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.ServiceAccounts.List.route) }
            Self.record("LangSmithContracts3.V1.ServiceAccounts.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.ServiceAccounts.Create.route) }
            Self.record("LangSmithContracts3.V1.ServiceAccounts.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.ServiceAccounts.Get.route) }
            Self.record("LangSmithContracts3.V1.ServiceAccounts.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.ServiceAccounts.Update.route) }
            Self.record("LangSmithContracts3.V1.ServiceAccounts.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.ServiceAccounts.Delete.route) }
            Self.record("LangSmithContracts3.V1.ServiceAccounts.ApiKeys.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.ServiceAccounts.ApiKeys.route) }
            Self.record("LangSmithContracts3.V1.UsageLimits.Org.Default.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.UsageLimits.Org.Default.Get.route) }
            Self.record("LangSmithContracts3.V1.UsageLimits.Org.Default.Replace.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.UsageLimits.Org.Default.Replace.route) }
            Self.record("LangSmithContracts3.V1.UsageLimits.Org.Default.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.UsageLimits.Org.Default.Delete.route) }
            Self.record("LangSmithContracts3.V1.UsageLimits.Org.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.UsageLimits.Org.List.route) }
            Self.record("LangSmithContracts3.V1.UsageLimits.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.UsageLimits.List.route) }
            Self.record("LangSmithContracts3.V1.UsageLimits.Replace.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.UsageLimits.Replace.route) }
            Self.record("LangSmithContracts3.V1.UsageLimits.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.UsageLimits.Delete.route) }
            Self.record("LangSmithContracts3.V1.Settings.Handle.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Settings.Handle.Create.route) }
            Self.record("LangSmithContracts3.V1.Settings.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Settings.Get.route) }
            Self.record("LangSmithContracts3.V1.Repos.Tags.GetQuery.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Repos.Tags.GetQuery.route) }
            Self.record("LangSmithContracts3.V1.Repos.Tags.List.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.Tags.List.route) }
            Self.record("LangSmithContracts3.V1.Repos.Tags.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.Tags.Create.route) }
            Self.record("LangSmithContracts3.V1.Repos.Tags.GetOwner.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.Tags.GetOwner.route) }
            Self.record("LangSmithContracts3.V1.Repos.Tags.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.Tags.Update.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("LangSmithContracts3.V1.Repos.Tags.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.Tags.Delete.route) }
            Self.record("LangSmithContracts3.V1.Repos.OptimizeJob.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Repos.OptimizeJob.Run.route) }
            Self.record("LangSmithContracts3.V1.Repos.Owners.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.Owners.Get.route) }
            Self.record("LangSmithContracts3.V1.Repos.Owners.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.Owners.Create.route) }
            Self.record("LangSmithContracts3.V1.Repos.Owners.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.Owners.Delete.route) }
            Self.record("LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.List.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.List.route) }
            Self.record("LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Create.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Create.route) }
            Self.record("LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Get.route) }
            Self.record("LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Delete.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Delete.route) }
            Self.record("LangSmithContracts3.V1.Repos.OptimizationJobs.List.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.OptimizationJobs.List.route) }
            Self.record("LangSmithContracts3.V1.Repos.OptimizationJobs.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.OptimizationJobs.Create.route) }
            Self.record("LangSmithContracts3.V1.Repos.OptimizationJobs.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.OptimizationJobs.Get.route) }
            Self.record("LangSmithContracts3.V1.Repos.OptimizationJobs.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.OptimizationJobs.Update.route) }
            Self.record("LangSmithContracts3.V1.Repos.OptimizationJobs.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.OptimizationJobs.Delete.route) }
            Self.record("LangSmithContracts3.V1.Repos.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Repos.List.route) }
            Self.record("LangSmithContracts3.V1.Repos.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Repos.Create.route) }
            Self.record("LangSmithContracts3.V1.Repos.DeleteQuery.route", expected: 4) { Benchmark.consume(LangSmithContracts3.V1.Repos.DeleteQuery.route) }
            Self.record("LangSmithContracts3.V1.Repos.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Repos.Get.route) }
            Self.record("LangSmithContracts3.V1.Repos.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Repos.Update.route) }
            Self.record("LangSmithContracts3.V1.Repos.DeleteOwner.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Repos.DeleteOwner.route) }
            Self.record("LangSmithContracts3.V1.Repos.Fork.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Repos.Fork.route) }
            Self.record("LangSmithContracts3.V1.Likes.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Likes.Create.route) }
            Self.record("LangSmithContracts3.V1.Comments.Like.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Comments.Like.Run.route) }
            Self.record("LangSmithContracts3.V1.Comments.Like.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts3.V1.Comments.Like.Delete.route) }
            Self.record("LangSmithContracts3.V1.Comments.ListOwnerRepoQuery.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Comments.ListOwnerRepoQuery.route) }
            Self.record("LangSmithContracts3.V1.Comments.CreateOwnerRepoRequest.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Comments.CreateOwnerRepoRequest.route) }
            Self.record("LangSmithContracts3.V1.Comments.ListOwnerRepoParentCommentId.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Comments.ListOwnerRepoParentCommentId.route) }
            Self.record("LangSmithContracts3.V1.Comments.CreateOwnerRepoParentCommentId.route", expected: 2) {
                Benchmark.consume(LangSmithContracts3.V1.Comments.CreateOwnerRepoParentCommentId.route)
            }
            Self.record("LangSmithContracts3.V1.Agents.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Agents.List.route) }
            Self.record("LangSmithContracts3.V1.Agents.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Agents.Create.route) }
            Self.record("LangSmithContracts3.V1.Agents.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Agents.Get.route) }
            Self.record("LangSmithContracts3.V1.Agents.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Agents.Update.route) }
            Self.record("LangSmithContracts3.V1.Agents.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Agents.Delete.route) }
            Self.record("LangSmithContracts3.V1.Commits.List.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Commits.List.route) }
            Self.record("LangSmithContracts3.V1.Commits.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Commits.Create.route) }
            Self.record("LangSmithContracts3.V1.Commits.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Commits.Get.route) }
            Self.record("LangSmithContracts3.V1.Hub.Environments.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Hub.Environments.Get.route) }
            Self.record("LangSmithContracts3.V1.Hub.Environments.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Hub.Environments.Create.route) }
            Self.record("LangSmithContracts3.V1.Hub.Environments.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Hub.Environments.Update.route) }
            Self.record("LangSmithContracts3.V1.Hub.Environments.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts3.V1.Hub.Environments.Delete.route) }
        }
    }
#endif
