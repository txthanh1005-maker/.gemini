# Academic Paper & LaTeX Review Checklist

This checklist is the standard reference for `researcher_review`, `english_teacher` (in Academic Mode), and `latex_writer` when drafting, formatting, or reviewing research papers.

## 1. Citation & Literature Review (Anti-Hallucination)
- [ ] **Verification:** Every cited paper must actually exist. Check authors, title, and DOI/URL.
- [ ] **Relevance:** Does the cited paper actually support the claim being made?
- [ ] **Formatting:** Are citations formatted consistently according to the required style (e.g., IEEE, ACM, APA)? Are they correctly mapped to the `.bib` file?

## 2. Methodology & Logic
- [ ] **Assumptions:** Are all physical and mathematical assumptions clearly stated and justified?
- [ ] **Reproducibility:** Is the methodology detailed enough that another researcher could replicate the experiment/code?
- [ ] **Data Integrity:** Are the data sources explicitly mentioned? Are edge cases or anomalies in the data discussed?

## 3. Results & Claims
- [ ] **Evidence-based:** Are all conclusions directly supported by the results? (No over-extrapolating).
- [ ] **Visualizations:** Do all figures and tables have clear captions? Are axes labeled properly with units? Are they referenced in the text (e.g., "As shown in Fig. 1...")?
- [ ] **Statistical Significance:** If comparing models, is there an analysis of statistical significance or just an absolute difference?

## 4. Academic Tone & Grammar
- [ ] **Objectivity:** Avoid first-person pronouns ("I", "We") unless specifically permitted by the journal style. Use passive voice or objective phrasing where appropriate.
- [ ] **Clarity:** Sentences should be concise and direct. Avoid flowery language or overly complex vocabulary that obscures the technical meaning.
- [ ] **Transitions:** Are there clear logical transitions between paragraphs and sections?

## 5. LaTeX Formatting Standards
- [ ] **Structure:** Does the document have standard sections (Abstract, Introduction, Methodology, Results, Discussion, Conclusion, References)?
- [ ] **Math Mode:** Are all inline variables enclosed in `$ $`? Are standalone equations properly numbered using `\begin{equation}`?
- [ ] **Compilation:** Are there any missing packages (e.g., `amsmath`, `graphicx`, `cite`) that would cause compilation to fail?
