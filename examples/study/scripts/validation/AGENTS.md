# Example subproject · Independent validation

- Use the threshold of 0.50 set during development. Classify a patient as positive when the patient score is at least 0.50.
- The primary metric is accuracy. Divide the number of correctly classified patients by the total number of patients evaluated. Report the numerator, denominator, and percentage.
- Put true classes in the rows of the confusion matrix and predicted classes in the columns. Order both axes as 0, 1.
- Use the independent validation cohort only for evaluation. Fix the model, preprocessing parameters, and threshold before evaluation.
