#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Lang_Smith_Calls_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("LangSmithContracts.API.WellKnown.OauthAuthorizationServer.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.WellKnown.OauthAuthorizationServer.Get.route) }
            Self.record("LangSmithContracts.API.WellKnown.OpenidConfiguration.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.WellKnown.OpenidConfiguration.Get.route) }
            Self.record("LangSmithContracts.API.V2.AiSearch.Parse.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.AiSearch.Parse.Run.route) }
            Self.record("LangSmithContracts.API.V2.CustomApps.List.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.CustomApps.List.route) }
            Self.record("LangSmithContracts.API.V2.CustomApps.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.CustomApps.Create.route) }
            Self.record("LangSmithContracts.API.V2.CustomApps.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.CustomApps.Get.route) }
            Self.record("LangSmithContracts.API.V2.CustomApps.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.CustomApps.Update.route) }
            Self.record("LangSmithContracts.API.V2.CustomApps.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.CustomApps.Delete.route) }
            Self.record("LangSmithContracts.API.V2.Datasets.Public.ExperimentRuns.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Datasets.Public.ExperimentRuns.route) }
            Self.record("LangSmithContracts.API.V2.Datasets.Versions.List.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Datasets.Versions.List.route) }
            Self.record("LangSmithContracts.API.V2.Datasets.List.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Datasets.List.route) }
            Self.record("LangSmithContracts.API.V2.Datasets.ExperimentRuns.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Datasets.ExperimentRuns.route) }
            Self.record("LangSmithContracts.API.V2.Platform.BulkExports.Destinations.List.route", expected: 2) {
                Benchmark.consume(LangSmithContracts.API.V2.Platform.BulkExports.Destinations.List.route)
            }
            Self.record("LangSmithContracts.API.V2.Platform.BulkExports.Runs.List.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Platform.BulkExports.Runs.List.route) }
            Self.record("LangSmithContracts.API.V2.Platform.BulkExports.List.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Platform.BulkExports.List.route) }
            Self.record("LangSmithContracts.API.V2.Platform.GatewayPolicies.List.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Platform.GatewayPolicies.List.route) }
            Self.record("LangSmithContracts.API.V2.PlaygroundSettings.List.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.PlaygroundSettings.List.route) }
            Self.record("LangSmithContracts.API.V2.Public.Threads.Messages.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Public.Threads.Messages.Get.route) }
            Self.record("LangSmithContracts.API.V2.Public.Threads.Runs.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Public.Threads.Runs.Get.route) }
            Self.record("LangSmithContracts.API.V2.Public.Threads.Stats.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Public.Threads.Stats.Get.route) }
            Self.record("LangSmithContracts.API.V2.Public.Threads.Stats.GetStream.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Public.Threads.Stats.GetStream.route) }
            Self.record("LangSmithContracts.API.V2.Public.Threads.Traces.Runs.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts.API.V2.Public.Threads.Traces.Runs.Get.route) }
            Self.record("LangSmithContracts.API.V2.Public.Threads.Traces.Runs.GetStream.route", expected: 4) {
                Benchmark.consume(LangSmithContracts.API.V2.Public.Threads.Traces.Runs.GetStream.route)
            }
            Self.record("LangSmithContracts.API.V2.Public.Threads.Traces.List.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Public.Threads.Traces.List.route) }
            Self.record("LangSmithContracts.API.V2.Public.Threads.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Public.Threads.Get.route) }
            Self.record("LangSmithContracts.API.V2.Public.Run.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts.API.V2.Public.Run.Get.route) }
            Self.record("LangSmithContracts.API.V2.Public.Runs.Query.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Public.Runs.Query.Run.route) }
            Self.record("LangSmithContracts.API.V2.Runs.Query.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Runs.Query.Run.route) }
            Self.record("LangSmithContracts.API.V2.Runs.Query.Stream.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Runs.Query.Stream.route) }
            Self.record("LangSmithContracts.API.V2.Runs.Rules.List.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Runs.Rules.List.route) }
            Self.record("LangSmithContracts.API.V2.Runs.Users.Query.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Runs.Users.Query.Run.route) }
            Self.record("LangSmithContracts.API.V2.Runs.Url.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Runs.Url.Get.route) }
            Self.record("LangSmithContracts.API.V2.Runs.Share.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Runs.Share.Delete.route) }
            Self.record("LangSmithContracts.API.V2.Runs.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Runs.Get.route) }
            Self.record("LangSmithContracts.API.V2.Runs.ShareRunId.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Runs.ShareRunId.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.BatchDelete.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.BatchDelete.Run.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.List.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.List.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrls.Delete.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.Status.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.Status.Get.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.GetQuery.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.GetQuery.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.Create.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.GetName.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.GetName.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.Update.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.Delete.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.DownloadUrl.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.DownloadUrl.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrl.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.ServiceUrl.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.Snapshot.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.Snapshot.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.Start.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.Start.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Boxes.Stop.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Boxes.Stop.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs.Create.route", expected: 4) {
                Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs.Delete.route", expected: 4) {
                Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Tabs.Delete.route)
            }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Create.route", expected: 3) {
                Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Create.route)
            }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Update.route", expected: 3) {
                Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Update.route)
            }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Delete.route", expected: 3) {
                Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Delete.route)
            }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Controller.route", expected: 4) {
                Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Controller.route)
            }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Links.route", expected: 4) {
                Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Browsers.Attachments.Links.route)
            }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Browsers.Extensions.Load.Run.route", expected: 3) {
                Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Browsers.Extensions.Load.Run.route)
            }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Browsers.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Browsers.Create.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Browsers.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Browsers.Get.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Registries.GetQuery.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Registries.GetQuery.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Registries.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Registries.Create.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Registries.GetName.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Registries.GetName.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Registries.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Registries.Update.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Registries.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Registries.Delete.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Snapshots.GetQuery.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Snapshots.GetQuery.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Snapshots.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Snapshots.Create.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Snapshots.GetSnapshotId.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Snapshots.GetSnapshotId.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Snapshots.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Snapshots.Delete.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.SnapshotsByName.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.SnapshotsByName.Get.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Usage.Costs.List.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Usage.Costs.List.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Usage.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Usage.Get.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Volumes.List.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Volumes.List.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Volumes.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Volumes.Create.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Volumes.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Volumes.Get.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Volumes.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Volumes.Update.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Volumes.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Volumes.Delete.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Volumes.Clone.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Volumes.Clone.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Commands.Query.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Commands.Query.Run.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Commands.Output.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Commands.Output.Get.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Commands.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Commands.Create.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Commands.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Commands.Get.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Download.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Download.Get.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Download.Head.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Download.Head.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Kill.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Kill.Run.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Resume.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Resume.Run.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Start.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Start.Run.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Stdin.Run.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Execute.Ws.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Execute.Ws.Get.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Execute.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Execute.Run.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Query.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Query.Run.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Get.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Tunnel.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Tunnel.Get.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Glob.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Glob.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Grep.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Grep.route) }
            Self.record("LangSmithContracts.API.V2.Sandboxes.Upload.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sandboxes.Upload.route) }
            Self.record("LangSmithContracts.API.V2.Sessions.Views.List.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Sessions.Views.List.route) }
            Self.record("LangSmithContracts.API.V2.Sessions.List.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sessions.List.route) }
            Self.record("LangSmithContracts.API.V2.Sessions.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sessions.Create.route) }
            Self.record("LangSmithContracts.API.V2.Sessions.DeleteQuery.route", expected: 4) { Benchmark.consume(LangSmithContracts.API.V2.Sessions.DeleteQuery.route) }
            Self.record("LangSmithContracts.API.V2.Sessions.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sessions.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("LangSmithContracts.API.V2.Sessions.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sessions.Update.route) }
            Self.record("LangSmithContracts.API.V2.Sessions.DeleteSessionId.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sessions.DeleteSessionId.route) }
            Self.record("LangSmithContracts.API.V2.Threads.Query.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Threads.Query.Run.route) }
            Self.record("LangSmithContracts.API.V2.Threads.Query.Stream.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Threads.Query.Stream.route) }
            Self.record("LangSmithContracts.API.V2.Threads.Stats.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Threads.Stats.Run.route) }
            Self.record("LangSmithContracts.API.V2.Threads.Stats.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Threads.Stats.Get.route) }
            Self.record("LangSmithContracts.API.V2.Threads.Share.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Threads.Share.Get.route) }
            Self.record("LangSmithContracts.API.V2.Threads.Share.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Threads.Share.Create.route) }
            Self.record("LangSmithContracts.API.V2.Threads.Share.Delete.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Threads.Share.Delete.route) }
            Self.record("LangSmithContracts.API.V2.Threads.Traces.List.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Threads.Traces.List.route) }
            Self.record("LangSmithContracts.API.V2.Traces.Query.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Traces.Query.Run.route) }
            Self.record("LangSmithContracts.API.V2.Traces.Query.Stream.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Traces.Query.Stream.route) }
            Self.record("LangSmithContracts.API.V2.Traces.Runs.List.route", expected: 3) { Benchmark.consume(LangSmithContracts.API.V2.Traces.Runs.List.route) }
            Self.record("LangSmithContracts.API.V2.Workspaces.Current.Secrets.List.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Workspaces.Current.Secrets.List.route) }
            Self.record("LangSmithContracts.API.V2.Workspaces.List.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Workspaces.List.route) }
            Self.record("LangSmithContracts.API.V2.Sql.Query.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sql.Query.Run.route) }
            Self.record("LangSmithContracts.API.V2.Sql.Query.Stream.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.V2.Sql.Query.Stream.route) }
            Self.record("LangSmithContracts.API.Auth.Public.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Auth.Public.Get.route) }
            Self.record("LangSmithContracts.API.AwsMarketplace.Register.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.AwsMarketplace.Register.Run.route) }
            Self.record("LangSmithContracts.API.Me.Providers.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Me.Providers.Get.route) }
            Self.record("LangSmithContracts.API.Oauth.Authorize.Approve.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Oauth.Authorize.Approve.Run.route) }
            Self.record("LangSmithContracts.API.Oauth.Authorize.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Oauth.Authorize.Get.route) }
            Self.record("LangSmithContracts.API.Oauth.Client.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Oauth.Client.Get.route) }
            Self.record("LangSmithContracts.API.Oauth.Device.Authorize.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Oauth.Device.Authorize.Create.route) }
            Self.record("LangSmithContracts.API.Oauth.Device.Code.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Oauth.Device.Code.Create.route) }
            Self.record("LangSmithContracts.API.Oauth.Register.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Oauth.Register.Run.route) }
            Self.record("LangSmithContracts.API.Oauth.Revoke.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Oauth.Revoke.Run.route) }
            Self.record("LangSmithContracts.API.Oauth.Token.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Oauth.Token.Create.route) }
            Self.record("LangSmithContracts.API.Orgs.Current.DataPlanes.GetQuery.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Orgs.Current.DataPlanes.GetQuery.route) }
            Self.record("LangSmithContracts.API.Orgs.Current.DataPlanes.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Orgs.Current.DataPlanes.Create.route) }
            Self.record("LangSmithContracts.API.Orgs.Current.DataPlanes.GetId.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Orgs.Current.DataPlanes.GetId.route) }
            Self.record("LangSmithContracts.API.Orgs.Current.DataPlanes.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Orgs.Current.DataPlanes.Update.route) }
            Self.record("LangSmithContracts.API.Orgs.Current.DataPlanes.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Orgs.Current.DataPlanes.Delete.route) }
            Self.record("LangSmithContracts.API.Repos.Tags.History.List.route", expected: 4) { Benchmark.consume(LangSmithContracts.API.Repos.Tags.History.List.route) }
            Self.record("LangSmithContracts.API.Userinfo.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Userinfo.Get.route) }
            Self.record("LangSmithContracts.API.Workspaces.Current.TtlSettings.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Workspaces.Current.TtlSettings.Get.route) }
            Self.record("LangSmithContracts.API.Workspaces.Current.TtlSettings.Replace.route", expected: 2) { Benchmark.consume(LangSmithContracts.API.Workspaces.Current.TtlSettings.Replace.route) }
        }
    }
#endif
