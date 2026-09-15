# Résumé Recommendations

These suggestions are based only on what already exists in `favour-main.tex`. Anything that
would require new facts (real numbers, dates, links) is flagged so you can supply accurate
information rather than inventing it.

## 1. Quantify more bullets with metrics
Several bullets already have strong, specific numbers (ROC-AUC 67% -> 71%, 12% loan uptake,
15% account volume, 98% classification rate, 93% chatbot accuracy). A few remaining bullets
are qualitative and would land harder with a metric **if you have a real figure**:

- Interswitch EWS platform bullet: no outcome metric. Consider adding scale or impact
  (e.g., number of loans/lenders monitored, reduction in missed-default response time).
- "measurable decrease in unresolved loans" (Interswitch): replace "measurable" with the
  actual percentage or count if known.
- Evidently AI drift monitoring bullet: add the scale (models/pipelines monitored) or the
  reliability improvement if you can measure it.
- Loan retention/churn dashboard bullet: add a retention improvement figure if available.
- Renmoney bullets (scorecards, propensity model, policy docs): currently have no metrics;
  add approval-rate, turnaround-time, or collections-lift numbers if you have them.

> Do not estimate or round up numbers you cannot verify. Leave a bullet qualitative rather
> than fabricating a statistic.

## 2. Strengthen the Professional Summary
The summary is solid but dense (one long block). Consider:
- Leading with your strongest differentiator (credit risk + production ML + GenAI/LLM work,
  which is a rare and current combination clearly shown in your experience).
- Tightening to 3-4 sentences so a recruiter reads it in one glance.
- The "88% latency" phrasing in the Bluechip chatbot bullet is ambiguous (latency is not
  usually a percentage). Reword to real units (e.g., "sub-second latency" or "Xms p95") if
  you know the actual figure.

## 3. Consider a Projects / Publications section
Your experience already references named, concrete builds (real-time credit portfolio
platform, Transaction Classifier NLP, Wema Wiki RAG chatbot, CBN eNaira CLV predictor).
If any of these are shareable (public repos, write-ups, demos, or an AWS Community Builder
blog/talk), a short **Projects** or **Publications/Talks** section with links would add
credibility. Only add items you can actually link to.

## 4. Keyword / ATS optimization
The document already sets `\pdfgentounicode=1` and uses a machine-readable template, which
is good. To improve keyword matching:
- Mirror the exact terminology used in target job descriptions (e.g., "MLOps", "LLM",
  "RAG", "feature engineering", "model monitoring") - most already appear; ensure the ones
  that matter for your target roles are present in Skills and bullets.
- Keep skills as plain text (already done) rather than graphics, so parsers read them.
- Avoid the special curly apostrophe in "company’s" (line ~170); use a straight apostrophe
  to prevent occasional parsing/encoding quirks in older ATS systems.

## 5. Consistency polish
- Date formats are inconsistent: "April 2024", "Apr 2022", "Jul 2021", "Jan 2020",
  "Mar. 2018", "Aug. 2011", "June 2015". Pick one style (e.g., "Apr 2024") and apply it
  everywhere.
- "Data  Engineering" in Core Competencies has a double space; reduce to one.
- Job title spacing: "Senior Data Scientist- Consultant" should be
  "Senior Data Scientist - Consultant" (space before the dash) for consistency.
- Capitalization of tools varies: "opay, moniepoint and palmpay", "Aws Bedrock",
  "OpenAI API's", "MongoDb". Standardize to the vendors' official casing (OPay, Moniepoint,
  PalmPay, AWS Bedrock, OpenAI APIs, MongoDB).
- "API's" and "APIs" both appear; use "APIs" (no apostrophe for plurals).

## 6. Section ordering
Current order (Core Competencies -> Professional Summary -> Experience -> Technical Skills ->
Education -> Training -> Community) is reasonable for a senior IC. Two small ideas:
- Consider placing **Professional Summary** first (before Core Competencies) so the reader
  gets the narrative before the keyword grid.
- **Technical Skills** and **Core Competencies** overlap conceptually; you could merge or
  clearly differentiate them (Competencies = domains/themes, Technical Skills = tools) to
  avoid redundancy and save space.

## 7. Small correctness items already fixed
- Header email `mailto:` now matches the displayed address.
- LinkedIn `href` now points to the displayed handle.
- Role location standardized to "Lagos, Nigeria".
- Typos corrected: "MTN Nigeria" and "high-risk borrowers".
