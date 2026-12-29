public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentResultRow: Hashable, Sendable, JSON.Coded {
        public var inputs: JSON
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var rowId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var expectedOutputs: JSON?
        public var actualOutputs: JSON?
        public var evaluationScores: [LangSmith.FeedbackCreateCore]?
        public var runName: String?
        public var error: String?
        public var runMetadata: JSON?

        public init(
            inputs: JSON,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            rowId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            expectedOutputs: JSON? = nil,
            actualOutputs: JSON? = nil,
            evaluationScores: [LangSmith.FeedbackCreateCore]? = nil,
            runName: String? = nil,
            error: String? = nil,
            runMetadata: JSON? = nil
        ) {
            self.inputs = inputs
            self.startTime = startTime
            self.endTime = endTime
            self.rowId = rowId
            self.expectedOutputs = expectedOutputs
            self.actualOutputs = actualOutputs
            self.evaluationScores = evaluationScores
            self.runName = runName
            self.error = error
            self.runMetadata = runMetadata
        }
    }
}
