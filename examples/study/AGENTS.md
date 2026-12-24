# Example study · Patient-level binary classification

## Study population

- Predict a binary outcome for each patient from multiple samples. Give each patient equal weight in the evaluation.
- Each row represents one sample. `sample_id` is unique, `patient_id` identifies the patient, and `label` is the patient's outcome (0 or 1). `sample_score` is the predicted probability of a positive outcome for that sample.
- Split cohorts by `patient_id`. Keep all samples from a patient in the same cohort. If a patient has conflicting labels, list the affected records and pause calculation of the affected metrics.

## Scoring and reporting

- Use the arithmetic mean of a patient's sample probabilities as the patient score. Weight each sample equally within that patient.
- Aggregate probabilities before applying the threshold specified for the evaluation. Report sample count, patient count, and the number of patients in each outcome class.
