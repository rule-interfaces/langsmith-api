#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Router_Multipart
    import Lang_Smith_Contracts_4
    import Lang_Smith_Types
    import Testing

    extension Allocations {
        @Test
        func `Parts of new examples read and written`() {
            let file = HTTP.Body.Multipart.File(name: "a", content: [])
            let sent = ["1": [file], "1.inputs": [file]]
            let examples = LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Create(
                exampleId: ["1": file],
                exampleIdInputs: ["1.inputs": file]
            )
            Self.record("LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Create.init(values:files:)", expected: 10) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Create(values: .init(), files: sent))
            }
            Self.record("LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Create.files", expected: 4) {
                Benchmark.consume(examples.files)
            }
        }

        @Test
        func `Parts of changed examples read`() {
            let file = HTTP.Body.Multipart.File(name: "a", content: [])
            let sent = ["1": [file], "1.inputs": [file]]
            Self.record("LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Update.init(values:files:)", expected: 10) {
                Benchmark.consume(LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Update(values: .init(), files: sent))
            }
        }
    }
#endif
