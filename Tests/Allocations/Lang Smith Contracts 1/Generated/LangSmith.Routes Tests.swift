#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Lang_Smith_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("LangSmithContracts1.V1.Info.Health.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Info.Health.Get.route) }
            Self.record("LangSmithContracts1.V1.Info.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Info.Get.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Metadata.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Metadata.Get.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.Run.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.Configs.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.Configs.Get.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.Configs.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.Configs.Create.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.Configs.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.Configs.Update.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.Configs.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.Configs.Delete.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.Clusters.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.Clusters.Get.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.Runs.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.Runs.Get.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.GetSessionIdQuery.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.GetSessionIdQuery.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.Create.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.GetSessionIdJobId.route", expected: 4) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.GetSessionIdJobId.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.Update.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Insights.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Insights.Delete.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Views.Rename.Update.route", expected: 4) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Views.Rename.Update.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Views.List.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Views.List.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Views.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Views.Create.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Views.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Views.Get.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Views.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Views.Update.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Views.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Views.Delete.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Resolutions.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Resolutions.Get.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Dashboard.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Dashboard.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Get.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Update.route) }
            Self.record("LangSmithContracts1.V1.Sessions.DeleteSessionId.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Sessions.DeleteSessionId.route) }
            Self.record("LangSmithContracts1.V1.Sessions.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Sessions.List.route) }
            Self.record("LangSmithContracts1.V1.Sessions.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Sessions.Create.route) }
            Self.record("LangSmithContracts1.V1.Sessions.DeleteQuery.route", expected: 4) { Benchmark.consume(LangSmithContracts1.V1.Sessions.DeleteQuery.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Stats.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Stats.Get.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.UsageLimits.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.UsageLimits.Get.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Shared.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Shared.Get.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Shared.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Shared.Delete.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Get.route", expected: 2) {
                Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Get.route)
            }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Secrets.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Secrets.List.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Secrets.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Secrets.Create.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Secrets.Replace.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Secrets.Replace.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Secrets.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Secrets.Delete.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.List.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.List.route)
            }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Create.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Create.route)
            }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Get.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Get.route)
            }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Update.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Update.route)
            }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Delete.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Delete.route)
            }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.TagKeys.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.TagKeys.List.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.TagKeys.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.TagKeys.Create.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.TagKeys.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.TagKeys.Get.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.TagKeys.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.TagKeys.Update.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.TagKeys.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.TagKeys.Delete.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Taggings.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Taggings.List.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Taggings.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Taggings.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Taggings.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Taggings.Delete.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.List.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Tags.Resources.Create.route", expected: 2) {
                Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Tags.Resources.Create.route)
            }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Tags.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Tags.List.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Members.Active.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Members.Active.List.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Members.Pending.List.route", expected: 2) {
                Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Members.Pending.List.route)
            }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Update.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Update.route)
            }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Delete.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Members.Pending.Delete.route)
            }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Members.Batch.Create.route", expected: 2) {
                Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Members.Batch.Create.route)
            }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Members.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Members.Get.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Members.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Members.Create.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Members.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Members.Update.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Current.Members.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Current.Members.Delete.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Pending.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Pending.List.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Pending.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Pending.Delete.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Pending.Claim.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Pending.Claim.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.List.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Create.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Get.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Update.route) }
            Self.record("LangSmithContracts1.V1.Workspaces.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Workspaces.Delete.route) }
            Self.record("LangSmithContracts1.V1.AuditLogs.Operations.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.AuditLogs.Operations.Get.route) }
            Self.record("LangSmithContracts1.V1.AuditLogs.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.AuditLogs.List.route) }
            Self.record("LangSmithContracts1.V1.TtlSettings.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.TtlSettings.List.route) }
            Self.record("LangSmithContracts1.V1.TtlSettings.Replace.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.TtlSettings.Replace.route) }
            Self.record("LangSmithContracts1.V1.Orgs.TtlSettings.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.TtlSettings.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.TtlSettings.Replace.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.TtlSettings.Replace.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Create.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Get.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Replace.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Replace.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.ModelPriceMap.Delete.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Setup.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Setup.Run.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Info.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Info.Get.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Info.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Info.Update.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Billing.Usage.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Billing.Usage.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Get.route", expected: 2) {
                Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Export.Get.route)
            }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage.Get.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Billing.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Billing.Get.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Dashboard.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Dashboard.Get.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.PaymentMethod.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.PaymentMethod.Create.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.BusinessInfo.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.BusinessInfo.Get.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.BusinessInfo.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.BusinessInfo.Create.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Plan.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Plan.Create.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Roles.Restriction.Replace.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Roles.Restriction.Replace.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Roles.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Roles.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Roles.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Roles.Create.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Roles.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Roles.Update.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Roles.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Roles.Delete.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Members.Active.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Members.Active.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("LangSmithContracts1.V1.Orgs.Current.Members.Pending.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Members.Pending.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Members.Pending.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Members.Pending.Update.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Members.Pending.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Members.Pending.Delete.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Members.Batch.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Members.Batch.Create.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Members.Basic.Batch.Create.route", expected: 2) {
                Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Members.Basic.Batch.Create.route)
            }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Members.PersonalAccessTokens.List.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Members.PersonalAccessTokens.List.route)
            }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Members.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Members.Get.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Members.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Members.Create.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Members.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Members.Update.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Members.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Members.Delete.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.SsoSettings.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.SsoSettings.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.SsoSettings.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.SsoSettings.Create.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.SsoSettings.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.SsoSettings.Update.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.SsoSettings.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.SsoSettings.Delete.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.LoginMethods.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.LoginMethods.Update.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.User.LoginMethods.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.User.LoginMethods.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.StripeCheckoutSession.Create.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.StripeCheckoutSession.Create.route)
            }
            Self.record("LangSmithContracts1.V1.Orgs.Current.ServiceKeys.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.ServiceKeys.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Create.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Update.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Delete.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.TracingKeys.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.TracingKeys.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.TracingKeys.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.TracingKeys.Create.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.TracingKeys.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.TracingKeys.Get.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.TracingKeys.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.TracingKeys.Delete.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Revocation.Create.route", expected: 4) {
                Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Revocation.Create.route)
            }
            Self.record("LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Revocation.Delete.route", expected: 4) {
                Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Revocation.Delete.route)
            }
            Self.record("LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.List.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Create.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Create.route)
            }
            Self.record("LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Delete.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Delete.route)
            }
            Self.record("LangSmithContracts1.V1.Orgs.Current.SetDefaultSsoProvision.Run.route", expected: 3) {
                Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.SetDefaultSsoProvision.Run.route)
            }
            Self.record("LangSmithContracts1.V1.Orgs.Current.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Current.Get.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Deletion.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Deletion.Get.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Permissions.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Permissions.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Pending.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Pending.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Pending.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Pending.Delete.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Pending.Claim.route", expected: 3) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Pending.Claim.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Members.Basic.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Members.Basic.Update.route) }
            Self.record("LangSmithContracts1.V1.Orgs.List.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.List.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Create.route) }
            Self.record("LangSmithContracts1.V1.Orgs.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts1.V1.Orgs.Delete.route) }
        }
    }
#endif
