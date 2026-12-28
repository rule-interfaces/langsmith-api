public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct PromptimConfig: Hashable, Sendable, JSON.Coded {
        public var messageIndex: Int64
        public var taskDescription: String
        public var datasetName: String
        public var evaluators: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var numEpochs: Int64
        public var autoCommit: Bool
        public var trainSplit: String?
        public var devSplit: String?
        public var testSplit: String?

        public init(
            messageIndex: Int64,
            taskDescription: String,
            datasetName: String,
            evaluators: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            numEpochs: Int64,
            autoCommit: Bool,
            trainSplit: String? = nil,
            devSplit: String? = nil,
            testSplit: String? = nil
        ) {
            self.messageIndex = messageIndex
            self.taskDescription = taskDescription
            self.datasetName = datasetName
            self.evaluators = evaluators
            self.numEpochs = numEpochs
            self.autoCommit = autoCommit
            self.trainSplit = trainSplit
            self.devSplit = devSplit
            self.testSplit = testSplit
        }
    }
}
