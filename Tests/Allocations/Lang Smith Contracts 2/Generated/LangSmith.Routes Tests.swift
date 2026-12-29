#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Lang_Smith_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("LangSmithContracts2.V1.Examples.Count.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Examples.Count.Get.route) }
            Self.record("LangSmithContracts2.V1.Examples.Bulk.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Examples.Bulk.Create.route) }
            Self.record("LangSmithContracts2.V1.Examples.Bulk.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Examples.Bulk.Update.route) }
            Self.record("LangSmithContracts2.V1.Examples.Upload.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Examples.Upload.Create.route) }
            Self.record("LangSmithContracts2.V1.Examples.Validate.Bulk.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Examples.Validate.Bulk.Create.route) }
            Self.record("LangSmithContracts2.V1.Examples.Validate.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Examples.Validate.Run.route) }
            Self.record("LangSmithContracts2.V1.Examples.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Examples.Get.route) }
            Self.record("LangSmithContracts2.V1.Examples.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Examples.Update.route) }
            Self.record("LangSmithContracts2.V1.Examples.DeleteExampleId.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Examples.DeleteExampleId.route) }
            Self.record("LangSmithContracts2.V1.Examples.List.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Examples.List.route) }
            Self.record("LangSmithContracts2.V1.Examples.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Examples.Create.route) }
            Self.record("LangSmithContracts2.V1.Examples.DeleteQuery.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.Examples.DeleteQuery.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Stream.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Stream.Get.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Upload.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Upload.Run.route) }
            Self.record("LangSmithContracts2.V1.Datasets.UploadExperiment.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.UploadExperiment.Run.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Versions.Diff.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Versions.Diff.Get.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Versions.List.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Versions.List.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Version.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Version.Get.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Tags.Replace.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Tags.Replace.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Openai.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Openai.Get.route) }
            Self.record("LangSmithContracts2.V1.Datasets.OpenaiFt.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.OpenaiFt.Get.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Csv.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Csv.Get.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Jsonl.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Jsonl.Get.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Share.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Share.Get.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Share.Replace.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Share.Replace.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Share.Delete.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Share.Delete.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Comparative.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Comparative.Create.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Comparative.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Comparative.Delete.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Clone.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Clone.Run.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Splits.List.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Splits.List.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Splits.Replace.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Splits.Replace.route) }
            Self.record("LangSmithContracts2.V1.Datasets.StudioExperiment.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.StudioExperiment.Create.route) }
            Self.record("LangSmithContracts2.V1.Datasets.List.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Datasets.List.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Create.route) }
            Self.record("LangSmithContracts2.V1.Datasets.DeleteQuery.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.Datasets.DeleteQuery.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Get.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Update.route) }
            Self.record("LangSmithContracts2.V1.Datasets.DeleteDatasetId.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Datasets.DeleteDatasetId.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Runs.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Runs.route) }
            Self.record("LangSmithContracts2.V1.Datasets.Generate.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Datasets.Generate.route) }
            Self.record("LangSmithContracts2.V1.Runs.Rules.DecisionModels.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.DecisionModels.Create.route) }
            Self.record("LangSmithContracts2.V1.Runs.Rules.TrajectoryModels.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.TrajectoryModels.Create.route) }
            Self.record("LangSmithContracts2.V1.Runs.Rules.Validate.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.Validate.Run.route) }
            Self.record("LangSmithContracts2.V1.Runs.Rules.Logs.V2.List.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.Logs.V2.List.route) }
            Self.record("LangSmithContracts2.V1.Runs.Rules.Logs.List.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.Logs.List.route) }
            Self.record("LangSmithContracts2.V1.Runs.Rules.LastApplied.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.LastApplied.Get.route) }
            Self.record("LangSmithContracts2.V1.Runs.Rules.Trigger.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.Trigger.Run.route) }
            Self.record("LangSmithContracts2.V1.Runs.Rules.List.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.List.route) }
            Self.record("LangSmithContracts2.V1.Runs.Rules.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.Create.route) }
            Self.record("LangSmithContracts2.V1.Runs.Rules.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("LangSmithContracts2.V1.Runs.Rules.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.Delete.route) }
            Self.record("LangSmithContracts2.V1.Runs.Rules.TriggerRuleId.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Runs.Rules.TriggerRuleId.route) }
            Self.record("LangSmithContracts2.V1.Runs.Threads.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Threads.Get.route) }
            Self.record("LangSmithContracts2.V1.Runs.Share.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.Runs.Share.Get.route) }
            Self.record("LangSmithContracts2.V1.Runs.Share.Replace.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Runs.Share.Replace.route) }
            Self.record("LangSmithContracts2.V1.Runs.Share.Delete.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.Runs.Share.Delete.route) }
            Self.record("LangSmithContracts2.V1.Runs.Query.Validate.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Query.Validate.Run.route) }
            Self.record("LangSmithContracts2.V1.Runs.Query.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Query.Run.route) }
            Self.record("LangSmithContracts2.V1.Runs.GenerateQuery.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.GenerateQuery.Run.route) }
            Self.record("LangSmithContracts2.V1.Runs.Stats.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Stats.Run.route) }
            Self.record("LangSmithContracts2.V1.Runs.Batch.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Batch.Create.route) }
            Self.record("LangSmithContracts2.V1.Runs.Multipart.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Multipart.Create.route) }
            Self.record("LangSmithContracts2.V1.Runs.Group.Stats.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Group.Stats.Run.route) }
            Self.record("LangSmithContracts2.V1.Runs.Group.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Group.Create.route) }
            Self.record("LangSmithContracts2.V1.Runs.Delete.Traces.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Delete.Traces.Create.route) }
            Self.record("LangSmithContracts2.V1.Runs.Delete.Run.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Delete.Run.route) }
            Self.record("LangSmithContracts2.V1.Runs.Experiments.Evaluate.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Runs.Experiments.Evaluate.route) }
            Self.record("LangSmithContracts2.V1.Runs.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Runs.Get.route) }
            Self.record("LangSmithContracts2.V1.Runs.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Update.route) }
            Self.record("LangSmithContracts2.V1.Runs.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Runs.Create.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Formulas.List.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Formulas.List.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Formulas.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Formulas.Create.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Formulas.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Formulas.Get.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Formulas.Replace.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Formulas.Replace.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Formulas.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Formulas.Delete.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Tokens.List.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Tokens.List.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Tokens.CreateRequest.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Tokens.CreateRequest.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Tokens.Get.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Tokens.Get.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Tokens.CreateToken.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Tokens.CreateToken.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Get.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Update.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Update.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Delete.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Delete.route) }
            Self.record("LangSmithContracts2.V1.Feedback.List.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.List.route) }
            Self.record("LangSmithContracts2.V1.Feedback.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Feedback.Create.route) }
            Self.record("LangSmithContracts2.V1.Public.Run.GetShareTokenQuery.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Run.GetShareTokenQuery.route) }
            Self.record("LangSmithContracts2.V1.Public.Run.GetShareTokenId.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.Public.Run.GetShareTokenId.route) }
            Self.record("LangSmithContracts2.V1.Public.Runs.Query.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Runs.Query.Run.route) }
            Self.record("LangSmithContracts2.V1.Public.Feedbacks.List.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Feedbacks.List.route) }
            Self.record("LangSmithContracts2.V1.Public.Datasets.Sessions.List.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Datasets.Sessions.List.route) }
            Self.record("LangSmithContracts2.V1.Public.Datasets.SessionsBulk.List.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Public.Datasets.SessionsBulk.List.route) }
            Self.record("LangSmithContracts2.V1.Public.Datasets.Runs.Query.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Datasets.Runs.Query.Run.route) }
            Self.record("LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Datasets.Runs.GenerateQuery.Run.route) }
            Self.record("LangSmithContracts2.V1.Public.Datasets.Runs.Stats.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Datasets.Runs.Stats.Run.route) }
            Self.record("LangSmithContracts2.V1.Public.Datasets.Runs.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Datasets.Runs.Get.route) }
            Self.record("LangSmithContracts2.V1.Public.Datasets.Feedback.List.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Datasets.Feedback.List.route) }
            Self.record("LangSmithContracts2.V1.Public.Datasets.Comparative.List.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Datasets.Comparative.List.route) }
            Self.record("LangSmithContracts2.V1.Public.Datasets.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Datasets.Get.route) }
            Self.record("LangSmithContracts2.V1.Public.Examples.Count.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Examples.Count.Get.route) }
            Self.record("LangSmithContracts2.V1.Public.Examples.List.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Examples.List.route) }
            Self.record("LangSmithContracts2.V1.Public.Schemas.MessageJson.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Schemas.MessageJson.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("LangSmithContracts2.V1.Public.Schemas.TooldefJson.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.Public.Schemas.TooldefJson.Get.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Populate.Run.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Populate.Run.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Runs.ByKey.Create.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Runs.ByKey.Create.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Runs.Delete.Run.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Runs.Delete.Run.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Runs.Resolve.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Runs.Resolve.Get.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Runs.List.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Runs.List.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Runs.Create.route", expected: 5) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Runs.Create.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Runs.Update.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Runs.Update.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Runs.DeleteQueueRunId.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Runs.DeleteQueueRunId.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Run.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Run.Get.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Queues.List.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Queues.List.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.TotalSize.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.TotalSize.Get.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.TotalArchived.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.TotalArchived.Get.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Size.Get.route", expected: 4) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Size.Get.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Status.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Status.Create.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.List.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.List.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Create.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Create.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.DeleteQuery.route", expected: 5) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.DeleteQuery.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Get.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Get.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Update.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Update.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.DeleteQueueId.route", expected: 3) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.DeleteQueueId.route) }
            Self.record("LangSmithContracts2.V1.AnnotationQueues.Export.route", expected: 5) { Benchmark.consume(LangSmithContracts2.V1.AnnotationQueues.Export.route) }
            Self.record("LangSmithContracts2.V1.Ace.Execute.Create.route", expected: 2) { Benchmark.consume(LangSmithContracts2.V1.Ace.Execute.Create.route) }
        }
    }
#endif
