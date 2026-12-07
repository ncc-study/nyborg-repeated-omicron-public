
setwd("path/to/project")

pbn::initialize_project(
  version = "v69",
  home = "path/to/project",
  folders = c(
    main = "path/to/data"
  ),
  generated = list(
    project = "2025-nyborg-dobbelomikron",
    source_md5 = c(
      "v69_functions/_cfg.R" = "17face26d014ec6b69ee69454c57e786",
      "v69_functions/analyses.R" = "22463a655215387437a0436a9a748ac0",
      "v69_functions/data_arms.R" = "acaf0d8afdf04ac38840694d5c9d1594",
      "v69_functions/data_clean.R" = "0e42c3428a5c256a5deaff99084753ae",
      "v69_functions/data_cohort.R" = "09aa76312729c8b0dcf33dcf638fa15d",
      "v69_functions/data_fake.R" = "d4b9c839b00a000baae5feeaf2cc71a0",
      "v69_functions/data_raw.R" = "4dad2bdd234aa3252e98a1ad35509fb7",
      "v69_functions/expect.R" = "e8a68a26680302c5943ccb1f79c478b7",
      "v69_functions/fit_models.R" = "daa15e7df342e2cbebe298f0037b1f50",
      "v69_functions/fit_paf.R" = "aacdafa7614b8ad65ff0f494c336a9f4",
      "v69_functions/fit_pool.R" = "b37e4d53f72b0b3985c35fe4da39ccdf",
      "v69_functions/fit_prex.R" = "19ebcc6cc9771fa91994ab098dc38e38",
      "v69_functions/fit_results.R" = "b1e9d584c50a54f9fa9f7f95fcc5eef4",
      "v69_functions/fit_waning_assumption.R" = "89c3d9f3ee784feb898851ce4cc47549",
      "v69_functions/output.R" = "2df3f2bdbd2d4cbe08b6e9628412e780",
      "v69_functions/output_data_xlsx.R" = "ebc904cd4d04e79f087b9b5b236cb0c9",
      "v69_functions/output_dot_plot.R" = "007c666b8032d89feae4e319e3643456",
      "v69_functions/output_ed_fig_7.R" = "841b5e0f0313f8bc342381d48db569c6",
      "v69_functions/output_ed_figures.R" = "6dfb062575dde7563c4ba5cab1e5f469",
      "v69_functions/output_figure_2.R" = "0e1655526d14fc6ebeb55ad07c821bf2",
      "v69_functions/output_figure_3.R" = "bdfa118d4de20bd1d5eca50cf542b680",
      "v69_functions/output_figure_4.R" = "a5180d401a151c60a15056da51f91874",
      "v69_functions/output_table_1.R" = "8142399010251219801ce11753a61678",
      "v69_functions/output_tables.R" = "3f59a5fe5a5d74c0dd5fb4cc0b546b2f",
      "v69_functions/output_theme.R" = "775067b8321fe210994bd84125cc6a61",
      "v69_functions/prep_descriptive.R" = "f7edb51677c459b753986aee3c4fa5d6",
      "v69_functions/prep_figure_2.R" = "606944787b9952251a65cfc8be662046",
      "v69_functions/stat_primitives.R" = "2b9d8f0d2ecd275be4d5e58a5f5a0807",
      "v69_functions/taxonomy.R" = "08cb56b88148cc127bb019ddff266529",
      "v69_run.R" = "f5cd80f953cc8e5ef65cbe42e23aa362"
    ),
    code = quote({

CFG <- list(
  scenarios = data.frame(
    scenario = c("real", "known", "planted", "planted_paf", "null"),
    sims = c(1, 1, 1, 1, 1),
    output = c(FALSE, FALSE, FALSE, FALSE, FALSE)
  ),
  data_file = "qs_2026-05-29_full.qs",

  ssb_07459 = data.table::data.table(
    gen_gender = factor(
      rep(c("Female", "Male"), each = 88L),
      levels = c("Female", "Male")
    ),
    age = rep(18:105, 2L),
    pop = as.numeric(c(
        32816L, 33146L, 32460L, 32602L, 32482L, 32251L, 32932L, 34531L, 35048L, 35490L,
        36502L, 37522L, 37478L, 37682L, 38282L, 38775L, 39595L, 40403L, 39815L, 39496L,
        38309L, 37694L, 37009L, 36714L, 36058L, 36287L, 35701L, 35685L, 35090L, 34771L,
        34045L, 34543L, 35605L, 36990L, 36470L, 37682L, 37693L, 37179L, 37728L, 37230L,
        36186L, 35444L, 34847L, 34132L, 33073L, 31907L, 31330L, 30798L, 30550L, 30273L,
        29378L, 29515L, 28426L, 27841L, 27153L, 26419L, 24595L, 24805L, 24332L, 24061L,
        24204L, 24390L, 21158L, 19541L, 16741L, 14973L, 12519L, 12106L, 10960L, 9737L,
        8443L, 7270L, 6127L, 5176L, 4408L, 3901L, 3111L, 2435L, 1718L, 1252L,
        874L, 621L, 431L, 294L, 147L, 91L, 46L, 80L,
        35478L, 35814L, 34702L, 34794L, 34689L, 33635L, 34648L, 36704L, 37090L, 37063L,
        38184L, 39242L, 39284L, 39480L, 39886L, 41048L, 41443L, 41809L, 41351L, 41052L,
        39279L, 39540L, 38788L, 37962L, 37981L, 37941L, 36760L, 37442L, 36683L, 36413L,
        35260L, 36080L, 36616L, 37896L, 38094L, 39216L, 38914L, 38430L, 38979L, 38480L,
        37215L, 37126L, 36249L, 35413L, 33463L, 32710L, 31924L, 31199L, 30880L, 29911L,
        28908L, 28657L, 27690L, 26479L, 25689L, 25102L, 23746L, 23491L, 22912L, 22641L,
        22130L, 21946L, 18443L, 17145L, 14288L, 12189L, 9645L, 9305L, 7995L, 6711L,
        5628L, 4560L, 3625L, 2869L, 2227L, 1908L, 1354L, 970L, 672L, 464L,
        298L, 190L, 134L, 68L, 39L, 10L, 9L, 33L
    ))
  ),

  ssb_08921_education = c(
    "Primary/lower secondary (7-10 yrs)" = 820710,
    "Upper secondary (12 yrs)" = 1604151 + 160360,
    "Higher education, <4 yrs" = 1180287,
    "Higher education, 4+ yrs" = 606586
  ),
  ssb_08921_education_missing = 21762,

  n_impute = if (pbn::real_data_is_fake()) 2L else 20L,
  n_maxit = if (pbn::real_data_is_fake()) 1L else 30L,
  mi_seed = 4L,

  t_last_cap = 6.0,
  t_last_pred_cap = 3.0,
  traj_eval_years = 1,
  common_support = c(0.75, 1.5),

  norway_pop_full = data.table::data.table(
    c_age = factor(
      rep(c("18-29", "30-39", "40-49", "50-59", "60-69", "70+"), 2L),
      levels = c("18-29", "30-39", "40-49", "50-59", "60-69", "70+")
    ),
    gen_gender = factor(
      rep(c("Female", "Male"), each = 6L),
      levels = c("Female", "Male")
    ),
    pop_cell = c(
      407782,
      387529,
      355903,
      368207,
      315803,
      420386,
      432043,
      404172,
      371310,
      380966,
      319314,
      362605
    )
  ),
  norway_pop_paf = data.table::data.table(
    c_age_paf = factor(
      c("18-29", "30-59", "60+"),
      levels = c("18-29", "30-59", "60+")
    ),
    pop_total = c(
      407782 + 432043,
      387529 + 355903 + 368207 + 404172 + 371310 + 380966,
      315803 + 420386 + 319314 + 362605
    )
  ),

  outcomes = c(
    "f6_symptoms_combined3w",
    "f6_symptoms_memory3w",
    "f6_symptoms_concentration3w",
    "f6_symptoms_fatigue3w"
  ),
  headline_outcome = "f6_symptoms_combined3w",

  cov_levels = c(
    "0->0",
    "0->1",
    "0->2",
    "1->1",
    "1->2",
    "1->3+",
    "2->2",
    "2->3+",
    "3+"
  ),

  ref_profile = list(
    c_age = "40-49",
    gen_gender = "Female",
    deriv_education = "Higher education, <4 yrs",
    deriv_hh_income = "600k-1000k",
    deriv_chron_sum = 0L,
    f6_cal_year = "2026",
    f5_outcome = 0L
  ),

  confounder_cols = c(
    "c_age",
    "gen_gender",
    "deriv_education",
    "deriv_hh_income",
    "deriv_chron_sum",
    "f6_cal_year"
  ),

  model_rhs_contrasts = paste(
    "covinteraction + f5_outcome + c_age +",
    "s(t_last, by = any_infection, bs = \"cr\") +",
    "factor(deriv_education) + factor(deriv_hh_income) +",
    "factor(gen_gender) + deriv_chron_sum + factor(f6_cal_year)"
  ),

  model_rhs_nof5 = paste(
    "covinteraction + c_age +",
    "s(t_last, by = any_infection, bs = \"cr\") +",
    "factor(deriv_education) + factor(deriv_hh_income) +",
    "factor(gen_gender) + deriv_chron_sum + factor(f6_cal_year)"
  ),

  model_rhs_paf = paste(
    "f6_n + c_age + factor(deriv_education) + factor(deriv_hh_income) +",
    "factor(gen_gender) + deriv_chron_sum + factor(f6_cal_year)"
  ),
  paf_quantities = c(
    "prev_main",
    "ap_main",
    "paf_main",
    "prev_nc",
    "ap_nc",
    "paf_nc",
    "ap_diff",
    "paf_diff"
  ),

  model_rhs_count_by = paste(
    "covinteraction + f5_outcome + c_age +",
    "s(t_last, by = is_count1,     bs = \"cr\") +",
    "s(t_last, by = is_count2,     bs = \"cr\") +",
    "s(t_last, by = is_count3plus, bs = \"cr\") +",
    "factor(deriv_education) + factor(deriv_hh_income) +",
    "factor(gen_gender) + deriv_chron_sum + factor(f6_cal_year)"
  ),

  gam_select = TRUE,

  contrasts_def = list(
    list(row = "1 new infection", prior = "0", a = "0->1", b = "0->0"),
    list(row = "2 new infections", prior = "0", a = "0->2", b = "0->0"),
    list(row = "1 new infection", prior = "1", a = "1->2", b = "1->1"),
    list(row = "2+ new infections", prior = "1", a = "1->3+", b = "1->1"),
    list(row = "1+ new infections", prior = "2", a = "2->3+", b = "2->2"),
    list(row = "step from 1 new", prior = "0", a = "0->2", b = "0->1"),
    list(row = "step from 1 new", prior = "1", a = "1->3+", b = "1->2")
  ),

  increment_pairs = list(
    c("0->1", "0->0"),
    c("0->2", "0->1"),
    c("1->2", "1->1"),
    c("1->3+", "1->2"),
    c("2->3+", "2->2")
  ),

  prex_rhs_post = paste(
    "covinteraction + lag_post + s(t_last, by = any_infection, bs = \"cr\") +",
    "c_age + factor(deriv_education) + factor(deriv_hh_income) +",
    "factor(gen_gender) + deriv_chron_sum + factor(f6_cal_year)"
  ),
  other_symptom_items = c(
    "fever3w",
    "highfever3w",
    "dyspnea3w",
    "cough3w",
    "musclepain3w",
    "sorethroat3w",
    "smelltaste3w",
    "nasalsymptoms3w",
    "headache3w",
    "abdominal3w"
  ),

  arm_spec = list(
    bss_vax2p_mi = list(
      label = "Primary (>=2 doses, covariate MI)",
      cohort = "bss_vax2p_mi",
      impute = TRUE,
      derive = "analytic",
      paf_only = FALSE
    ),
    bss_vax2p_cc = list(
      label = "Sensitivity (>=2 doses, complete case)",
      cohort = "bss_vax2p_cc",
      impute = FALSE,
      derive = "analytic",
      paf_only = FALSE
    ),
    bss_confirmed_cc = list(
      label = "Sensitivity (>=2 doses, PCR or antigen confirmed, complete case)",
      cohort = "bss_confirmed_cc",
      impute = FALSE,
      derive = "analytic",
      paf_only = FALSE
    ),
    bss_vaxany_cc = list(
      label = "Sensitivity (any vax, complete case)",
      cohort = "bss_vaxany_cc",
      impute = FALSE,
      derive = "analytic",
      paf_only = FALSE
    ),
    bss_vax2p_f4ref_cc = list(
      label = "PAF sensitivity (F4 reference for never-infected)",
      cohort = "bss_vax2p_cc",
      impute = FALSE,
      derive = "analyticf4ref",
      paf_only = TRUE
    )
  )
)

CFG$prex_rhs_pre <- paste(
  sub("lag_post", "lag_pre", CFG$prex_rhs_post, fixed = TRUE),
  "+ s(t_last_f5, by = any_infection_f5, bs = \"cr\")"
)

CFG$arms <- vapply(
  Filter(function(s) !isTRUE(s$paf_only), CFG$arm_spec),
  `[[`,
  character(1L),
  "label"
)
CFG$paf_sensitivity_arms <- vapply(
  Filter(function(s) isTRUE(s$paf_only), CFG$arm_spec),
  `[[`,
  character(1L),
  "label"
)

CFG$prex_pairs <- data.table::data.table(
  arm = c(
    "bss_vax2p_mi",
    rep("bss_vax2p_cc", 4L),
    "bss_confirmed_cc",
    "bss_vaxany_cc"
  ),
  spec = c(
    "base",
    "base",
    "no_early",
    "other_sym",
    "no_recent_f5",
    "base",
    "base"
  )
)

CFG$outcomes_contrast <- CFG$outcomes
CFG$outcomes_paf <- CFG$outcomes
CFG$outcomes_prex <- CFG$outcomes

CFG$emq_items <- c(
  ret_taskchecking = "Checking whether you did something",
  ret_times = "Forgetting when something happened",
  ret_told = "Forgetting being told something",
  fac_reading = "Rereading something already read",
  ret_tongue = "Word on the tip of the tongue",
  ret_plannedtasks = "Forgetting to do planned things",
  ret_details = "Forgetting details of the day before",
  att_conversation = "Forgetting what you just said",
  att_stories = "Losing the thread of a story",
  ret_messages = "Forgetting to pass on a message",
  att_mixing = "Mixing up details of what you were told",
  fac_misplacement = "Forgetting where you put things",
  att_repeating = "Repeating yourself"
)
CFG$emq_cuts <- 3L
CFG$outcomes_emq <- sprintf(
  "f6_emq%02dc%d",
  seq_along(CFG$emq_items),
  rep(CFG$emq_cuts, each = length(CFG$emq_items))
)

.OUTCOME_LABELS <- c(
  f6_symptoms_combined3w = "One or more symptoms",
  f6_symptoms_memory3w = "Memory",
  f6_symptoms_concentration3w = "Concentration",
  f6_symptoms_fatigue3w = "Fatigue"
)
.outcome_label <- function(oc) {
  lbl <- .OUTCOME_LABELS[oc]
  ifelse(is.na(lbl), as.character(oc), unname(lbl))
}

.DISPLAY_FILES <- c(
  figure_2 = "fig_2_prevalence_difference.pdf",
  figure_3 = "fig_3_negative_control.pdf",
  figure_4 = "fig_4_emq13_items.pdf",
  table_1 = "tab_1",
  table_2 = "tab_2",
  ed_fig_2 = "fig_ed2_form_dates_and_tlast.pdf",
  ed_fig_4 = "fig_ed4_waning.pdf",
  ed_fig_5 = "fig_ed5_contrasts_by_outcome.pdf",
  ed_fig_6 = "fig_ed6_f5_adjustment.pdf",
  ed_fig_7 = "fig_ed7_attribution.pdf",
  ed_table_1 = "tab_ed1",
  ed_table_2 = "tab_ed2",
  ed_table_3 = "tab_ed3",
  supp_fig_1 = "fig_s1_contrasts_by_cohort.pdf",
  supp_fig_2 = "fig_s2_common_support.pdf",
  supp_table_4 = "tab_s4",
  supp_table_5 = "tab_s5",
  supp_table_6 = "tab_s6",
  supp_table_7 = "tab_s7",
  tables = "tables.xlsx",
  data = "data_behind_figures.xlsx",
  p_values = "nonum_p_values.xlsx",
  diagnostic_mice_trace = "nonum_mice_trace.pdf",
  diagnostic_mice_rhat = "nonum_mice_rhat.xlsx"
)

CFG$figure_labels <- list(
  arm = c(
    bss_vax2p_mi = "Primary cohort (two or more doses, multiple imputation)",
    bss_vax2p_cc = "Two or more doses, complete case",
    bss_confirmed_cc = "Two or more doses, PCR- or antigen-confirmed, complete case",
    bss_vaxany_cc = "Any vaccination status, complete case"
  ),
  t_last = "Years since most recent infection",
  model = c(
    primary = "Shared waning curve",
    count = "Curve by number of infections",
    f5 = "Refit within F5 group"
  ),
  mice_variable = c(
    covinteraction = "Infection trajectory, F5 to F6",
    c_age = "Age group",
    gen_gender = "Sex",
    deriv_education = "Education",
    deriv_hh_income = "Household income",
    deriv_chron_sum = "Number of chronic diseases",
    f6_cal_year = "Calendar year of F6",
    c_age_paf = "Age band of the attributable fraction",
    f5_cal_year = "Calendar year of F5",
    t_last = "Years since most recent infection",
    any_infection = "Any infection by F6",
    t_last_f5 = "Years since most recent infection at F5",
    any_infection_f5 = "Any infection by F5",
    t_f5_to_f6 = "Years from the F5 infection to F6",
    n_other_f4 = "Number of other symptoms at F4",
    n_other_f5 = "Number of other symptoms at F5",
    f4_symptoms_memory3w = "Memory problems at F4",
    f5_symptoms_memory3w = "Memory problems at F5",
    f6_symptoms_memory3w = "Memory problems at F6",
    f4_symptoms_concentration3w = "Concentration problems at F4",
    f5_symptoms_concentration3w = "Concentration problems at F5",
    f6_symptoms_concentration3w = "Concentration problems at F6",
    f4_symptoms_fatigue3w = "Fatigue at F4",
    f5_symptoms_fatigue3w = "Fatigue at F5",
    f6_symptoms_fatigue3w = "Fatigue at F6",
    setNames(
      sprintf(
        "EMQ-13 item %d score at %s",
        seq_along(CFG$emq_items),
        rep(c("F4", "F5", "F6"), each = length(CFG$emq_items))
      ),
      sprintf(
        "%s_emqscore%02d",
        rep(c("f4", "f5", "f6"), each = length(CFG$emq_items)),
        seq_along(CFG$emq_items)
      )
    )
  ),
  prex_measure = c(
    main = "Main estimate",
    d = "Negative control outcome (F5)",
    bound = "Main estimate minus negative control"
  ),
  fig3_column = c(
    main = "a  Main estimate (F6)",
    d = "b  Negative control outcome (F5)",
    bound = "c  Main estimate minus\nnegative control"
  ),
  fig3_row = c(
    "0->1 vs 0->0" = "1st",
    "0->2 vs 0->1" = "2nd (none before F5)",
    "1->2 vs 1->1" = "2nd (1 before F5)",
    "1->3+ vs 1->2" = "3rd+ (1 before F5)",
    "2->3+ vs 2->2" = "3rd+ (2 before F5)"
  ),
  fig3_outcome = c(
    f6_symptoms_combined3w = "One or more\nsymptoms",
    f6_symptoms_memory3w = "Memory",
    f6_symptoms_concentration3w = "Concentration",
    f6_symptoms_fatigue3w = "Fatigue"
  ),
  fig34_marker = c(
    increment = "Infection-specific estimate",
    pooled = "Pooled estimate per infection (heterogeneity P \u2265 0.05)",
    heterogeneous = "Pooled estimate per infection (heterogeneity P < 0.05)"
  ),
  fig4_panel = c(
    "3" = "Memory failure more than once a week"
  ),
  supp_fig_2_analysis = c(
    main = "All participants",
    restricted = "Infected participants restricted to %s years since most recent infection"
  ),
  prex_spec = c(
    base = "Base",
    no_early = "Late-reported infections excluded",
    other_sym = "Adjusted for other symptoms",
    no_recent_f5 = "Recent pre-F5 infections excluded"
  ),
  paf_block = c(
    paf = "Attributable fraction, % (95% CI)",
    ap = "Attributable share of the population, % (95% CI)",
    n = "Adults with attributable symptoms, n (95% CI)"
  ),
  paf_measure = c(
    main = "Main",
    nc = "Negative control",
    diff = "Main minus negative control"
  )
)

.PDF_ENCODING <- "WinAnsi.enc"

arm_datasets <- function(data, arm, outcome) {
  spec <- CFG$arm_spec[[arm]]
  if (isTRUE(spec$impute)) {
    return(primary_analysis_datasets(data[[spec$cohort]], outcome))
  }
  src <- data[[spec$cohort]][[spec$derive]]
  if (spec$derive == "analyticf4ref") {
    src <- src[[spec$cohort]]
  }
  list(src[[outcome]])
}

arm_paf_datasets <- function(data, arm, outcome) {
  spec <- CFG$arm_spec[[arm]]
  ds <- arm_datasets(data, arm, outcome)
  paf <- if (isTRUE(spec$impute)) {
    primary_paf_datasets(data[[spec$cohort]], outcome)
  } else {
    list(build_paf_dt(ds[[1L]], outcome))
  }
  Map(function(a, b) list(nof5 = a, paf = b), ds, paf)
}

drop_person_level <- function(res) {
  res[setdiff(names(res), c("fit", "dd", "ids_by_imp", "cs_rows"))]
}

analysis_contrast <- function(data, argset) {
  iters <- lapply(
    arm_datasets(data, argset$arm, argset$outcome),
    fit_one_contrast,
    argset$outcome
  )
  drop_person_level(pool_fits(iters, argset$arm, argset$outcome))
}

analysis_paf <- function(data, argset) {
  iters <- lapply(
    arm_paf_datasets(data, argset$arm, argset$outcome),
    fit_one_paf,
    argset$outcome
  )
  drop_person_level(pool_fits(iters, argset$arm, argset$outcome))
}

count_levels <- function(tabs) {
  data.table::rbindlist(lapply(seq_along(tabs), function(i) {
    tabs[[i]][, .(imputation = i, n = .N), keyby = covinteraction]
  }))[, .(imputation, covinteraction, n)]
}

common_support_fits <- function(data, outcome) {
  ds <- arm_datasets(data, "bss_vax2p_mi", outcome)
  res <- pool_fits(
    lapply(ds, fit_one_contrast_cs, outcome),
    "bss_vax2p_mi_cs",
    outcome
  )
  res$n_window <- count_levels(res$cs_rows)
  res$n_main <- count_levels(lapply(ds, function(d) {
    prep_fit_dd(d)[, .(covinteraction = as.character(covinteraction))]
  }))
  res
}

analysis_common_support <- function(data, argset) {
  drop_person_level(common_support_fits(data, argset$outcome))
}

analysis_prex <- function(data, argset) {
  pair <- strsplit(argset$pair, "__", fixed = TRUE)[[1L]]
  c(
    list(arm = pair[1L], spec = pair[2L], outcome = argset$outcome),
    prex_fit(data, pair[1L], pair[2L], argset$outcome)
  )
}

analysis_prex_emq <- function(data, argset) {
  c(
    list(arm = argset$arm, spec = "base", outcome = argset$outcome),
    prex_fit(data, argset$arm, "base", argset$outcome)
  )
}

prex_fit <- function(data, arm, spec, outcome) {
  s <- prex_specs()[[spec]]
  if (isTRUE(CFG$arm_spec[[arm]]$impute)) {
    ds <- primary_analysis_datasets(data[[arm]], outcome)
    return(pool_prex(lapply(ds, fit_prex_pair, s$pre, s$post)))
  }
  dd <- prex_cc_data(data[[arm]][[arm]], outcome, s)
  pool_prex(list(fit_prex_pair(dd, s$pre, s$post)))
}

analysis_fit_rows <- function(data, argset) {
  arm <- argset$arm
  oc <- argset$outcome
  paf_ds <- arm_paf_datasets(data, arm, oc)
  dd <- if (isTRUE(CFG$arm_spec[[arm]]$paf_only)) {
    fit_one_nof5_rows(paf_ds[[1L]]$nof5)
  } else {
    prep_fit_dd(paf_ds[[1L]]$nof5)
  }
  out <- list(
    arm = arm,
    outcome = oc,
    dd = dd,
    ids_by_imp = lapply(paf_ds, function(x) x$paf$id)
  )
  if (arm == "bss_vax2p_mi") {
    cs <- lapply(arm_datasets(data, arm, oc), function(d) {
      prep_fit_dd(cs_window_rows(d))
    })
    out$common_support <- list(
      dd = cs[[1L]],
      cs_rows = lapply(cs, function(d) {
        d[, .(id, covinteraction = as.character(covinteraction), t_last)]
      })
    )
  }
  out
}

analysis_mice_diagnostics <- function(data, argset) {
  mids <- data$bss_vax2p_mi$mice_primary$mids
  list(chainMean = mids$chainMean, chainVar = mids$chainVar)
}

analysis_exclusion_log <- function(data, argset) {
  arms <- c("bss_vaxany_cc", "bss_vax2p_mi", "bss_vax2p_cc", "bss_confirmed_cc")
  unique(data.table::rbindlist(lapply(arms, function(a) data[[a]]$exclusions)))
}

analysis_tables_input <- function(data, argset) {
  v067_cohorts(data)
}

v067_cohorts <- function(data) {
  list(
    root = data$bss_vax2p_mi$root,
    bss_vax2p_mi = data$bss_vax2p_mi$bss_vax2p_mi,
    bss_vax2p_cc = data$bss_vax2p_cc$bss_vax2p_cc
  )
}

analysis_fig2 <- function(data, argset) {
  prep_figure_2(v067_cohorts(data))
}

analysis_descriptive <- function(data, argset) {
  prep_descriptive_tables(v067_cohorts(data))
}

analysis_waning_assumption <- function(data, argset) {
  waning_assumption_data(data$bss_vax2p_cc$analytic[[argset$outcome]])
}

analysis_enrol <- function(data, argset) {
  data$bss_vax2p_mi$enrol
}

blk_stack <- function(fr, arms, comp) {
  rows <- list()
  for (a in arms) {
    for (oc in CFG$outcomes) {
      tab <- fr[[sprintf("fit__%s__%s", a, oc)]][[comp]]
      if (length(tab) && nrow(tab)) {
        rows[[length(rows) + 1L]] <- data.table::data.table(
          arm = a,
          outcome = unname(.outcome_label(oc)),
          data.table::as.data.table(tab)
        )
      }
    }
  }
  data.table::rbindlist(rows, fill = TRUE)
}

blk_cell <- function(
  col,
  kind,
  text = NA_character_,
  n = NA_real_,
  base = NA_real_,
  est = NA_real_,
  lwr = NA_real_,
  upr = NA_real_,
  sd = NA_real_,
  p = NA_real_
) {
  data.frame(
    col = col,
    kind = kind,
    text = text,
    n = n,
    base = base,
    est = est,
    lwr = lwr,
    upr = upr,
    sd = sd,
    p = p
  )
}

blk_rows <- function(rows) {
  out <- do.call(rbind, rows)
  out$row <- rep(seq_along(rows), vapply(rows, nrow, integer(1L)))
  out[, c("row", setdiff(names(out), "row"))]
}

blk_note <- function(first_col, key, n = NA_real_, base = NA_real_) {
  blk_cell(first_col, "note", key, n = n, base = base)
}

blk_label_row <- function(label, cols, kind, label_kind = "label", ...) {
  rbind(
    blk_cell("Characteristic", label_kind, label),
    blk_cell(cols, kind, ...)
  )
}

blk_ref_cell <- function(ref_name, ref, lv) {
  if (is.null(ref) || !lv %in% names(ref)) {
    return(blk_cell(ref_name, "na_text"))
  }
  blk_cell(ref_name, "n_pct", n = ref[[lv]], base = sum(ref))
}

blk_char_rows <- function(
  groups,
  var,
  levels,
  ref_name = NULL,
  ref = NULL,
  drop_empty = FALSE,
  ref_missing = NULL
) {
  vals <- lapply(groups, function(g) as.character(g[[var]]))
  has <- function(lv) {
    any(vapply(vals, function(x) any(x == lv, na.rm = TRUE), logical(1L)))
  }
  if (drop_empty) {
    levels <- levels[vapply(levels, has, logical(1L))]
  }
  cols <- c(names(groups), ref_name)
  rows <- list(blk_label_row(var, cols, "empty", label_kind = "title"))
  for (lv in levels) {
    rows[[length(rows) + 1L]] <- rbind(
      blk_cell("Characteristic", "label", lv),
      blk_cell(
        names(groups),
        "n_pct",
        n = vapply(vals, function(x) sum(x == lv, na.rm = TRUE), numeric(1L)),
        base = vapply(vals, function(x) sum(!is.na(x)), numeric(1L))
      ),
      if (!is.null(ref_name)) blk_ref_cell(ref_name, ref, lv)
    )
  }
  miss <- vapply(vals, function(x) sum(is.na(x)), numeric(1L))
  if (any(miss > 0)) {
    ref_cell <- if (!is.null(ref_name)) {
      if (is.null(ref_missing)) {
        blk_cell(ref_name, "na_text")
      } else {
        blk_cell(ref_name, "int", n = ref_missing)
      }
    }
    rows[[length(rows) + 1L]] <- rbind(
      blk_cell("Characteristic", "label", "Missing"),
      blk_cell(names(groups), "int", n = miss),
      ref_cell
    )
  }
  rows
}

blk_table_1 <- function(results) {
  d <- results$tables_input$bss_vax2p_mi
  oc <- CFG$headline_outcome
  groups <- list(
    "Overall" = d,
    "No symptoms at F6" = d[which(d[[oc]] == 0L)],
    "Symptoms at F6" = d[which(d[[oc]] == 1L)]
  )
  cols <- names(groups)
  ages <- lapply(groups, function(g) g$gen_age[!is.na(g$gen_age)])
  reasons <- lapply(groups, function(g) {
    list(f5_c19_pos_reason_last = .REASON_LABELS[g$f5_c19_pos_reason_last])
  })
  rows <- c(
    list(
      blk_label_row("N", cols, "int", n = vapply(groups, nrow, numeric(1L))),
      blk_label_row(
        "Age, years",
        cols,
        "mean_sd",
        n = lengths(ages),
        est = vapply(
          ages,
          function(x) if (length(x)) mean(x) else NA_real_,
          numeric(1L)
        ),
        sd = vapply(
          ages,
          function(x) if (length(x)) stats::sd(x) else NA_real_,
          numeric(1L)
        )
      )
    ),
    blk_char_rows(groups, "c_age", levels(d$c_age)),
    blk_char_rows(groups, "gen_gender", levels(d$gen_gender)),
    blk_char_rows(groups, "deriv_education", levels(d$deriv_education)),
    blk_char_rows(groups, "deriv_hh_income", levels(d$deriv_hh_income)),
    blk_char_rows(groups, "deriv_chron_sum", .chron_levels(groups)),
    blk_char_rows(groups, "f4_vax", levels(d$f4_vax), drop_empty = TRUE),
    blk_char_rows(reasons, "f5_c19_pos_reason_last", .REASON_LABELS)
  )
  n_missing <- sum(is.na(d[[oc]]))
  keys <- c(
    "t1_data",
    "t1_pct",
    "t1_symptoms",
    if (n_missing > 0L) "t1_missing",
    "t1_reason",
    "t1_confirmed"
  )
  notes <- lapply(keys, function(k) {
    blk_note("Characteristic", k, n = n_missing)
  })
  blk_rows(c(rows, notes))
}

blk_ed_table_1 <- function(results) {
  root <- results$tables_input$root
  inc <- root$id %in% results$tables_input$bss_vax2p_mi$id
  groups <- list("Included" = root[which(inc)], "Excluded" = root[which(!inc)])
  ref_name <- "Norway, general population (Statistics Norway)"
  ssb <- CFG$ssb_07459
  band <- cut(
    ssb$age,
    breaks = c(18, 30, 40, 50, 60, 70, Inf),
    labels = c("18-29", "30-39", "40-49", "50-59", "60-69", "70+"),
    right = FALSE
  )
  ref_age <- tapply(ssb$pop, band, sum)
  ref_sex <- tapply(ssb$pop, ssb$gen_gender, sum)
  cols <- c(names(groups), ref_name)
  n_row <- blk_label_row(
    "N",
    cols,
    "int",
    n = c(vapply(groups, nrow, numeric(1L)), sum(ssb$pop))
  )
  rows <- c(
    list(n_row),
    blk_char_rows(groups, "c_age", levels(root$c_age), ref_name, ref_age),
    blk_char_rows(
      groups,
      "gen_gender",
      levels(root$gen_gender),
      ref_name,
      ref_sex
    ),
    blk_char_rows(
      groups,
      "deriv_education",
      levels(root$deriv_education),
      ref_name,
      CFG$ssb_08921_education,
      ref_missing = CFG$ssb_08921_education_missing
    ),
    blk_char_rows(
      groups,
      "deriv_hh_income",
      levels(root$deriv_hh_income),
      ref_name
    ),
    blk_char_rows(groups, "f4_vax", levels(root$f4_vax), ref_name),
    blk_char_rows(groups, "deriv_chron_sum", .chron_levels(groups), ref_name)
  )
  notes <- list(
    blk_note("Characteristic", "e1_data"),
    blk_note("Characteristic", "e1_base", n = sum(inc), base = sum(!inc)),
    blk_note("Characteristic", "e1_pct"),
    blk_note("Characteristic", "e1_norway")
  )
  blk_rows(c(rows, notes))
}

blk_paf_cell <- function(fr, arm, oc, stratum, block, measure, col) {
  pp <- fr[[sprintf("fit__%s__%s", arm, oc)]]$paf_pooled
  qn <- paste0(if (block == "n") "ap" else block, "_", measure)
  hit <- which(pp$stratum == stratum & pp$quantity == qn)
  e <- pp[hit]
  kind <- c(paf = "paf", ap = "ap", n = "paf_n")[[block]]
  blk_cell(
    col,
    kind,
    n = NA_real_,
    base = .paf_pop_lookup(stratum, CFG),
    est = e$est,
    lwr = e$lwr,
    upr = e$upr
  )
}

blk_table_2 <- function(results) {
  fr <- v69_fit_results(results)
  lab <- CFG$figure_labels
  ocs <- CFG$outcomes_paf
  rows <- list()
  for (b in names(lab$paf_block)) {
    rows[[length(rows) + 1L]] <- rbind(
      blk_cell("Measure", "paf_block", b),
      blk_cell(.outcome_label(ocs), "empty")
    )
    for (m in names(lab$paf_measure)) {
      rows[[length(rows) + 1L]] <- do.call(
        rbind,
        c(
          list(blk_cell("Measure", "label", lab$paf_measure[[m]])),
          lapply(ocs, function(oc) {
            blk_paf_cell(
              fr,
              "bss_vax2p_mi",
              oc,
              "Overall",
              b,
              m,
              .outcome_label(oc)
            )
          })
        )
      )
    }
  }
  notes <- lapply(sprintf("t2_%d", 1:6), function(k) blk_note("Measure", k))
  blk_rows(c(rows, notes))
}

blk_ed_table_2 <- function(results) {
  fr <- v69_fit_results(results)
  lab <- CFG$figure_labels
  arms <- c(CFG$arms, CFG$paf_sensitivity_arms)
  rows <- list()
  for (oc in CFG$outcomes_paf) {
    for (b in names(lab$paf_block)) {
      for (m in names(lab$paf_measure)) {
        rows[[length(rows) + 1L]] <- do.call(
          rbind,
          c(
            list(
              blk_cell("Outcome", "label", .outcome_label(oc)),
              blk_cell("Estimate", "paf_block", b),
              blk_cell("Measure", "label", lab$paf_measure[[m]])
            ),
            lapply(names(arms), function(a) {
              blk_paf_cell(fr, a, oc, "Overall", b, m, arms[[a]])
            })
          )
        )
      }
    }
  }
  notes <- lapply(sprintf("e2_%d", 1:3), function(k) blk_note("Outcome", k))
  blk_rows(c(rows, notes))
}

blk_ed_table_2_by_age <- function(results) {
  fr <- v69_fit_results(results)
  lab <- CFG$figure_labels
  rows <- list()
  for (b in names(lab$paf_block)) {
    for (m in c("main", "diff")) {
      for (s in levels(CFG$norway_pop_paf$c_age_paf)) {
        rows[[length(rows) + 1L]] <- do.call(
          rbind,
          c(
            list(
              blk_cell("Estimate", "paf_block", b),
              blk_cell("Measure", "label", lab$paf_measure[[m]]),
              blk_cell("Age group", "stratum", s)
            ),
            lapply(CFG$outcomes_paf, function(oc) {
              blk_paf_cell(fr, "bss_vax2p_mi", oc, s, b, m, .outcome_label(oc))
            })
          )
        )
      }
    }
  }
  notes <- lapply(sprintf("e2a_%d", 1:2), function(k) blk_note("Estimate", k))
  blk_rows(c(rows, notes))
}

blk_supp_table_6 <- function(results) {
  x <- results$descriptive$supp_table_6
  lab <- c(
    f6_symptoms_memory3w = "Memory problems",
    f6_symptoms_concentration3w = "Concentration problems",
    f6_symptoms_fatigue3w = "Fatigue"
  )
  ni <- length(CFG$emq_items)
  rows <- lapply(sort(unique(x$row)), function(i) {
    first <- if (i <= ni) {
      sprintf("Q%d %s", i, unname(CFG$emq_items[i]))
    } else {
      "Sum score"
    }
    do.call(
      rbind,
      c(
        list(blk_cell("EMQ-13 score", "label", first)),
        lapply(CFG$outcomes[-1L], function(oc) {
          y <- x[x$symptom == oc & x$row == i]
          rbind(
            blk_cell(
              paste0(lab[[oc]], ", No"),
              "mean_sd_raw",
              est = y$mean_no,
              sd = y$sd_no
            ),
            blk_cell(
              paste0(lab[[oc]], ", Yes"),
              "mean_sd_raw",
              est = y$mean_yes,
              sd = y$sd_yes
            ),
            blk_cell(paste0(lab[[oc]], ", P"), "pval_blank", p = y$p)
          )
        })
      )
    )
  })
  notes <- lapply(sprintf("s6_%d", 1:5), function(k) {
    blk_note("EMQ-13 score", k)
  })
  ranges <- lapply(CFG$outcomes[-1L], function(oc) {
    y <- x[x$symptom == oc]
    blk_cell(
      "EMQ-13 score",
      "note_s6_range",
      lab[[oc]],
      n = min(y$n_no),
      base = max(y$n_no),
      lwr = min(y$n_yes),
      upr = max(y$n_yes)
    )
  })
  blk_rows(c(rows, notes, ranges))
}

blk_results_para_1 <- function(results) {
  m <- results$tables_input$bss_vax2p_mi
  cc <- results$tables_input$bss_vax2p_cc
  en <- results$enrol
  row <- function(
    item,
    wave = NA_character_,
    year = NA_real_,
    n = NA_real_,
    total = NA_real_,
    est = NA_real_,
    lo = NA_real_,
    hi = NA_real_,
    date = as.Date(NA)
  ) {
    data.frame(item, wave, year, n, total, est, lo, hi, date)
  }
  gap <- stats::quantile(
    as.numeric(m$f6_form_created - m$f5_form_created),
    c(.5, .1, .9),
    na.rm = TRUE
  )
  dates <- lapply(c("f3", "f4", "f5", "f6"), function(w) {
    x <- as.integer(cc[[paste0(w, "_form_created")]])
    x <- x[!is.na(x)]
    if (!length(x)) {
      return(NULL)
    }
    q <- stats::quantile(x, .5, type = 7)
    row(
      "response_date",
      wave = toupper(w),
      date = as.Date(q[[1L]], origin = "1970-01-01")
    )
  })
  infected <- cc[which(
    !is.na(cc$t_last) & as.character(cc$covinteraction) != "0->0"
  )]
  tq <- stats::quantile(infected$t_last, c(.5, .1, .9), type = 7)
  do.call(
    rbind,
    c(
      lapply(seq_len(nrow(en)), function(i) {
        row("enrolled", year = en$year[i], n = en$N[i], total = sum(en$N))
      }),
      list(
        row(
          "age",
          n = nrow(m),
          est = mean(m$gen_age),
          lo = min(m$gen_age),
          hi = max(m$gen_age)
        ),
        row("f5_f6_days", est = gap[[1L]], lo = gap[[2L]], hi = gap[[3L]])
      ),
      dates,
      list(row("tlast", est = tq[[1L]], lo = tq[[2L]], hi = tq[[3L]]))
    )
  )
}

blk_emq <- function(pf, arm) {
  g <- expand.grid(item = seq_along(CFG$emq_items), cutoff = CFG$emq_cuts)
  x <- do.call(
    rbind,
    lapply(seq_len(nrow(g)), function(j) {
      r <- pf[[sprintf(
        "prex__%s__base__f6_emq%02dc%d",
        arm,
        g$item[j],
        g$cutoff[j]
      )]]
      pin <- r$per_infection
      data.frame(
        cutoff = g$cutoff[j],
        item = g$item[j],
        item_label = unname(CFG$emq_items[g$item[j]]),
        measure = pin$measure,
        estimate_pp = 100 * pin$estimate,
        lwr_pp = 100 * pin$lwr,
        upr_pp = 100 * pin$upr,
        p = pin$p,
        p_heterogeneity = r$equality$p[match(pin$measure, r$equality$measure)]
      )
    })
  )
  x$fdr <- stats::ave(x$p, x$cutoff, x$measure, FUN = function(p) {
    stats::p.adjust(p, method = "fdr")
  })
  x
}

blk_supp_table_5 <- function(results) {
  pf <- v69_prex_fits(results)
  arms <- CFG$prex_pairs$arm[CFG$prex_pairs$spec == "base"]
  do.call(
    rbind,
    lapply(arms, function(a) {
      x <- blk_emq(pf, a)
      b <- x[x$measure == "bound", ]
      b <- b[order(b$cutoff, b$item), ]
      out <- data.frame(
        cohort = CFG$figure_labels$arm[[a]],
        item = b$item,
        item_label = b$item_label,
        cutoff = b$cutoff
      )
      for (k in c("main", "d", "bound")) {
        xk <- x[x$measure == k, ]
        y <- xk[match(paste(b$cutoff, b$item), paste(xk$cutoff, xk$item)), ]
        out[[paste0(k, "_est")]] <- y$estimate_pp
        out[[paste0(k, "_lwr")]] <- y$lwr_pp
        out[[paste0(k, "_upr")]] <- y$upr_pp
        out[[paste0(k, "_het")]] <- y$p_heterogeneity
      }
      out$fdr <- b$fdr
      out
    })
  )
}

blk_prex <- function(pf, arm, spec, oc, increments = FALSE) {
  r <- pf[[sprintf("prex__%s__%s__%s", arm, spec, oc)]]
  x <- r$per_infection
  x$increment <- "Pooled per infection"
  if (increments) {
    x <- rbind(r$increments, x[, names(r$increments), with = FALSE])
  }
  one <- function(k) x[x$measure == k]
  rows <- unique(x$increment)
  out <- data.frame(
    outcome = unname(.outcome_label(oc)),
    cohort = CFG$figure_labels$arm[[arm]],
    specification = CFG$figure_labels$prex_spec[[spec]],
    increment = .arrow(rows),
    n = r$n
  )
  for (k in c("main", "d", "bound")) {
    out[[paste0(k, "_est")]] <- one(k)$estimate
    out[[paste0(k, "_lwr")]] <- one(k)$lwr
    out[[paste0(k, "_upr")]] <- one(k)$upr
    out[[paste0(k, "_het")]] <- r$equality$p[r$equality$measure == k]
  }
  out$p_bound <- one("bound")$p
  out
}

blk_supp_fig_2 <- function(results) {
  fr <- v69_fit_results(results)
  steps <- Filter(function(m) m$row != "step from 1 new", CFG$contrasts_def)
  keep_ab <- vapply(steps, function(m) paste(m$a, m$b), character(1L))
  one <- function(oc, ct, nt, an) {
    x <- ct[paste(ct$a, ct$b) %in% keep_ab]
    lo <- tapply(nt$n, nt$covinteraction, min)
    hi <- tapply(nt$n, nt$covinteraction, max)
    data.frame(
      outcome = unname(.outcome_label(oc)),
      analysis = an,
      a = x$a,
      b = x$b,
      estimate = x$estimate,
      lwr = x$lwr,
      upr = x$upr,
      n_a_min = as.numeric(lo[x$a]),
      n_a_max = as.numeric(hi[x$a]),
      n_b_min = as.numeric(lo[x$b]),
      n_b_max = as.numeric(hi[x$b])
    )
  }
  do.call(
    rbind,
    lapply(CFG$outcomes, function(oc) {
      r <- fr[[sprintf("fit__bss_vax2p_mi__%s", oc)]]
      cs <- r$common_support
      rbind(
        one(oc, r$contrasts, cs$n_main, "main"),
        one(oc, cs$contrasts, cs$n_window, "restricted")
      )
    })
  )
}

blocks <- list(
  "Fig. 1, Results para 1: exclusions" = pbn::block(
    function(results) {
      e <- results$exclusion_log
      data.frame(
        cohort = e$cohort,
        step = e$step,
        label = e$label,
        n_excluded = e$n_excluded,
        n_after = e$n_after
      )
    },
    format = "fmt_as_is"
  ),
  "Table 1" = pbn::block(blk_table_1, format = "fmt_cells"),
  "ED Table 1" = pbn::block(blk_ed_table_1, format = "fmt_cells"),
  "Results para 1, Exposure trends: enrolment, age, intervals, response dates" = pbn::block(
    blk_results_para_1,
    format = "fmt_results_para_1"
  ),
  "Exposure trends: % of participants by number of infections" = pbn::block(
    function(results) {
      d <- results$fig2$exposure
      d <- data.frame(
        wave = d$wave,
        count = as.character(d$count),
        share_pct = d$share_pct
      )
      two <- d[d$count %in% c("2", "3+"), ]
      rbind(
        d,
        data.frame(
          wave = unique(two$wave),
          count = "2+",
          share_pct = as.numeric(tapply(two$share_pct, two$wave, sum)[unique(
            two$wave
          )])
        )
      )
    },
    format = "fmt_exposure"
  ),
  "Symptom prevalence trends: standardized prevalence, % (95% CI)" = pbn::block(
    function(results) {
      d <- results$fig2$prevalence
      data.frame(
        outcome = as.character(d$outcome),
        group = as.character(d$group),
        wave = d$wave,
        est = d$prevalence_pct,
        lwr = d$lo_pct,
        upr = d$hi_pct
      )
    },
    format = "fmt_prevalence"
  ),
  "ED Fig. 5 and Supplementary Fig. 1, Supplementary Table 2: risk differences, pp (95% CI)" = pbn::block(
    function(results) {
      d <- blk_stack(v69_fit_results(results), names(CFG$arms), "contrasts")
      data.frame(
        outcome = d$outcome,
        a = d$a,
        b = d$b,
        arm = d$arm,
        estimate = d$estimate,
        lwr = d$lwr,
        upr = d$upr
      )
    },
    format = "fmt_contrasts_by_arm"
  ),
  "Results, sensitivity: pooled per infection main estimate, negative control outcome and bound, pp (95% CI)" = pbn::block(
    function(results) {
      pf <- v69_prex_fits(results)
      pairs <- CFG$prex_pairs
      do.call(
        rbind,
        lapply(CFG$outcomes_prex, function(oc) {
          do.call(
            rbind,
            lapply(seq_len(nrow(pairs)), function(i) {
              blk_prex(pf, pairs$arm[i], pairs$spec[i], oc)
            })
          )
        })
      )
    },
    format = "fmt_prex_pooled"
  ),
  "Supplementary Table 4" = pbn::block(
    function(results) {
      pf <- v69_prex_fits(results)
      pairs <- CFG$prex_pairs
      do.call(
        rbind,
        lapply(seq_len(nrow(pairs)), function(i) {
          do.call(
            rbind,
            lapply(CFG$outcomes_prex, function(oc) {
              blk_prex(pf, pairs$arm[i], pairs$spec[i], oc, increments = TRUE)
            })
          )
        })
      )
    },
    format = "fmt_supp_table_4"
  ),
  "Fig. 4: EMQ-13 items, pooled per infection, pp (95% CI) and FDR" = pbn::block(
    function(results) {
      x <- blk_emq(v69_prex_fits(results), "bss_vax2p_mi")
      x <- x[x$measure == "bound" & x$cutoff == FIG4_CUTOFF, ]
      x$heterogeneous <- x$p_heterogeneity < 0.05
      x <- x[order(x$cutoff, x$heterogeneous, x$fdr, x$item), ]
      x[, c(
        "cutoff",
        "item",
        "item_label",
        "estimate_pp",
        "lwr_pp",
        "upr_pp",
        "fdr",
        "heterogeneous"
      )]
    },
    format = "fmt_figure_4"
  ),
  "Heterogeneity tests: P values" = pbn::block(
    function(results) {
      pf <- v69_prex_fits(results)
      ms <- names(CFG$figure_labels$fig3_column)
      do.call(
        rbind,
        lapply(CFG$outcomes_prex, function(oc) {
          eq <- pf[[sprintf("prex__bss_vax2p_mi__base__%s", oc)]]$equality
          data.frame(
            outcome = unname(.outcome_label(oc)),
            measure = ms,
            p = eq$p[match(ms, eq$measure)]
          )
        })
      )
    },
    format = "fmt_p_values"
  ),
  "ED Fig. 2: time since the most recent infection by trajectory, years" = pbn::block(
    function(results) {
      cc <- results$tables_input$bss_vax2p_cc
      di <- cc[which(
        !is.na(cc$t_last) & as.character(cc$covinteraction) != "0->0"
      )]
      traj <- as.character(di$covinteraction)
      groups <- c("All infected", intersect(CFG$cov_levels, unique(traj)))
      do.call(
        rbind,
        lapply(groups, function(g) {
          t <- if (g == "All infected") di$t_last else di$t_last[traj == g]
          q <- stats::quantile(t, c(.1, .5, .9), type = 7)
          data.frame(
            trajectory = g,
            n = length(t),
            q10 = q[[1L]],
            median = q[[2L]],
            q90 = q[[3L]]
          )
        })
      )
    },
    format = "fmt_tlast"
  ),
  "Reference profile, Supplementary Table 1: predicted prevalence, % (95% CI)" = pbn::block(
    function(results) {
      d <- blk_stack(v69_fit_results(results), "bss_vax2p_mi", "preds_t1")
      data.frame(
        covinteraction = d$covinteraction,
        outcome = d$outcome,
        pred = d$pred,
        lwr = d$lwr,
        upr = d$upr
      )
    },
    format = "fmt_reference_profile"
  ),
  "ED Fig. 6, Supplementary Table 3: with and without F5 adjustment, pp (95% CI)" = pbn::block(
    function(results) {
      fr <- v69_fit_results(results)
      keyc <- c("arm", "outcome", "row", "prior", "a", "b")
      vals <- c(keyc, "estimate", "lwr", "upr")
      adj <- blk_stack(fr, "bss_vax2p_mi", "contrasts")[, vals, with = FALSE]
      nof5 <- blk_stack(fr, "bss_vax2p_mi", "contrasts_nof5")[,
        vals,
        with = FALSE
      ]
      d <- merge(adj, nof5, by = keyc, suffixes = c("_f5adj", "_nof5"))
      data.frame(
        outcome = d$outcome,
        a = d$a,
        b = d$b,
        est_adj = d$estimate_f5adj,
        lwr_adj = d$lwr_f5adj,
        upr_adj = d$upr_f5adj,
        est_nof5 = d$estimate_nof5,
        lwr_nof5 = d$lwr_nof5,
        upr_nof5 = d$upr_nof5,
        difference = d$estimate_nof5 - d$estimate_f5adj
      )
    },
    format = "fmt_f5_adjustment"
  ),
  "Abstract, PAF and burden: Table 2" = pbn::block(
    blk_table_2,
    format = "fmt_cells"
  ),
  "PAF sensitivity analyses: ED Table 2" = pbn::block(
    blk_ed_table_2,
    format = "fmt_cells"
  ),
  "PAF by age group, primary cohort: ED Table 2, second sheet" = pbn::block(
    blk_ed_table_2_by_age,
    format = "fmt_cells"
  ),
  "Symptom prevalence trends: infected minus never infected, pp (95% CI), Fig. 2" = pbn::block(
    function(results) {
      d <- results$fig2$difference
      data.frame(
        outcome = as.character(d$outcome),
        wave = d$wave,
        est = d$difference_pp,
        lwr = d$lo_pp,
        upr = d$hi_pp
      )
    },
    format = "fmt_difference"
  ),
  "n per infection trajectory (F5 -> F6), primary and complete-case cohorts" = pbn::block(
    function(results) {
      cnt <- function(arm) {
        table(as.character(results$tables_input[[arm]]$covinteraction))
      }
      a <- cnt("bss_vax2p_mi")
      b <- cnt("bss_vax2p_cc")
      traj <- intersect(CFG$cov_levels, union(names(a), names(b)))
      data.frame(
        trajectory = traj,
        N_primary = as.numeric(a[traj]),
        N_complete_case = as.numeric(b[traj])
      )
    },
    format = "fmt_trajectory_n"
  ),
  "ED Table 3: F3 and F4 prevalence by infection trajectory, % (95% CI)" = pbn::block(
    function(results) {
      x <- results$descriptive$ed_table_3
      data.frame(
        trajectory = .arrow(x$trajectory),
        wave = x$wave,
        outcome = .outcome_label(x$outcome),
        n_trajectory = x$n_trajectory,
        n = x$n,
        est = x$est_pct,
        lwr = x$lwr_pct,
        upr = x$upr_pct
      )
    },
    format = "fmt_ed_table_3"
  ),
  "Max FMI across MI estimands (primary cohort)" = pbn::block(
    function(results) {
      cm <- results$mice_diagnostics$chainMean
      data.frame(
        item = c("max_fmi", "m", "maxit"),
        value = c(max_fmi(v69_fit_results(results)), dim(cm)[3L], dim(cm)[2L])
      )
    },
    format = "fmt_max_fmi"
  ),
  "Supplementary Table 5: EMQ-13 items by cohort, pooled per infection, pp (95% CI) and FDR" = pbn::block(
    blk_supp_table_5,
    format = "fmt_supp_table_5"
  ),
  "Supplementary Table 6: EMQ-13 scores by memory, concentration and fatigue at F6, mean (SD) and P" = pbn::block(
    blk_supp_table_6,
    format = "fmt_supp_table_6"
  ),
  "Supplementary Table 6 headline: EMQ-13 sum score by memory problems, mean (SD) and P" = pbn::block(
    function(results) {
      x <- results$descriptive$supp_table_6
      y <- x[x$symptom == "f6_symptoms_memory3w" & x$row == max(x$row)]
      data.frame(
        mean_no = y$mean_no,
        sd_no = y$sd_no,
        mean_yes = y$mean_yes,
        sd_yes = y$sd_yes,
        p = y$p
      )
    },
    format = "fmt_supp_table_6_headline"
  ),
  "Supplementary Table 7: F6 response among F5 completers, % (95% CI)" = pbn::block(
    function(results) {
      x <- results$descriptive$supp_table_7$rows
      data.frame(
        characteristic = x$characteristic,
        level = x$level,
        n = x$n,
        n_f6 = x$n_f6,
        est = x$pct,
        lwr = x$lwr_pct,
        upr = x$upr_pct
      )
    },
    format = "fmt_supp_table_7"
  ),
  "Supplementary Fig. 2: main and common-support estimates, pp (95% CI)" = pbn::block(
    blk_supp_fig_2,
    format = "fmt_supp_fig_2"
  )
)
data_arm <- function(cp, arm) {
  d <- drop_enrol(pbn::cohort_data(cp))
  out <- list()
  out[[arm]] <- d
  out$analytic <- lapply(
    stats::setNames(nm = CFG$outcomes_contrast),
    function(oc) {
      build_analytic_dt(d, oc)
    }
  )
  out <- c(out, cohort_log(cp, arm))
  if (arm == "bss_vax2p_cc") {
    out$analyticf4ref <- f4_reference_dt(d)
  }
  if (arm == "bss_vax2p_mi") {
    out$root <- drop_enrol(cp$get_included("root"))
    out$bss_vaxany <- drop_enrol(cp$get_included("bss_vaxany"))
    out$mice_primary <- run_mice_primary(d)
    out$enrol <- enrol_counts(cp$get_everyone("root"))
  }
  out
}

drop_enrol <- function(d) {
  if ("enrol_year" %in% names(d)) {
    d[, enrol_year := NULL]
  }
  d
}

enrol_counts <- function(everyone) {
  year <- if (is.null(everyone$enrol_year)) integer(0) else everyone$enrol_year
  data.table::data.table(year = year)[, .N, keyby = year]
}

cohort_log <- function(cp, arm) {
  log <- cp$consort()[order(step)]
  log[, cohort_step := seq_len(.N), by = branch]
  everyone <- cp$get_everyone(arm)
  ids <- lapply(log$reason, function(r) {
    everyone$id[everyone$.cohort_status == r]
  })
  list(
    exclusions = log[, .(
      cohort = branch,
      step = cohort_step,
      label = reason,
      n_before = n_excluded + n_remaining,
      n_excluded,
      n_after = n_remaining
    )],
    excluded_ids = stats::setNames(
      ids,
      sprintf("%s|%d", log$branch, log$cohort_step)
    )
  )
}

build_analytic_dt <- function(cohort_dt, outcome) {
  f5_col <- sub("^f6_", "f5_", outcome)
  d <- data.table::copy(cohort_dt)
  d[, y := as.integer(get(outcome))]
  d[, f5_outcome := as.integer(get(f5_col))]
  d
}

f4_reference_dt <- function(d) {
  list(
    bss_vax2p_cc = lapply(stats::setNames(nm = CFG$outcomes_paf), function(oc) {
      f4_col <- sub("^f6_", "f4_", oc)
      a <- build_analytic_dt(d, oc)
      if (!is.null(a[[f4_col]])) {
        a[covinteraction == "0->0", y := as.integer(get(f4_col))]
      }
      a
    })
  )
}

run_mice_primary <- function(cohort_dt) {
  outcome_cols <- unlist(lapply(
    grep(
      "_symptoms_combined3w$",
      CFG$outcomes_prex,
      value = TRUE,
      invert = TRUE
    ),
    function(oc) paste0(c("f4_", "f5_", "f6_"), sub("^f6_", "", oc))
  ))
  vars <- unique(c(
    "covinteraction",
    CFG$confounder_cols,
    "c_age_paf",
    "f5_cal_year",
    "f6_cal_year",
    "t_last",
    "any_infection",
    "t_last_f5",
    "any_infection_f5",
    "t_f5_to_f6",
    "n_other_f4",
    "n_other_f5",
    outcome_cols,
    sprintf(
      "%s_emqscore%02d",
      rep(c("f4", "f5", "f6"), each = length(CFG$emq_items)),
      seq_along(CFG$emq_items)
    )
  ))
  imp_dt <- cohort_dt[, ..vars]

  mids_obj <- mice::mice(
    imp_dt,
    m = CFG$n_impute,
    maxit = CFG$n_maxit,
    method = mice::make.method(imp_dt),
    predictorMatrix = mice::make.predictorMatrix(imp_dt),
    seed = CFG$mi_seed,
    printFlag = FALSE
  )

  metadata_dt <- cohort_dt[, setdiff(names(cohort_dt), vars), with = FALSE]
  datasets <- lapply(seq_len(CFG$n_impute), function(i) {
    d <- data.table::setDT(mice::complete(mids_obj, i))
    d[, covinteraction := factor(covinteraction, levels = CFG$cov_levels)]
    d <- cbind(d, metadata_dt)
    derive_combined3w(d)
    derive_emq_items(d)
    d
  })
  list(mids = mids_obj, datasets = datasets)
}
data_clean <- function(raw) {
  raw <- janitor::clean_names(data.table::setDT(raw))
  enrol <- raw$b_form_created
  d <- clean_columns(raw)
  rm(raw)
  gc()
  clean_infections(d)
  clean_scores(d)
  clean_timing(d)
  if (!is.null(enrol)) {
    d[, enrol_year := data.table::year(as.Date(enrol))]
  }
  d
}

clean_columns <- function(raw) {
  keep_cols <- c(
    "gen_age",
    "gen_gender",
    "f3_symptoms_fatigue3w",
    "f3_symptoms_memory3w",
    "f3_symptoms_concentration3w",
    "f4_symptoms_fatigue3w",
    "f4_symptoms_memory3w",
    "f4_symptoms_concentration3w",
    "f5_symptoms_fatigue3w",
    "f5_symptoms_memory3w",
    "f5_symptoms_concentration3w",
    "f6_symptoms_fatigue3w",
    "f6_symptoms_memory3w",
    "f6_symptoms_concentration3w",
    "f0_form_created",
    "f1_form_created",
    "f2_form_created",
    "f3_form_created",
    "f4_form_created",
    "f5_form_created",
    "f6_form_created",
    "f5_c19_ever",
    "f6_c19_ever",
    "f4_c19_diag_times",
    "f5_c19_diag_times",
    "f6_c19_diag_times",
    "msis_last_positive",
    "f3_sars_cov2tested",
    "f4_sars_cov2tested",
    "gen_pos_self_rep",
    "f5_isaric_flw_first_sym_dat",
    "f6_isaric_flw_first_sym_dat",
    "f5_c19_pos_reason_last",
    "f6_c19_pos_reason_last",
    "f4_isaric_flw_cov_vacc",
    "f4_isaric_flw_cov_vacc_num",
    "deriv_education",
    "deriv_hh_income",
    "deriv_chron_sum",
    "b_hospitalised",
    "b_hospitalised_previously",
    "f1_hospitalised",
    "f1_hospitalised_previously",
    "f2_hospitalised",
    "f2_hospitalized_sars_co_v2",
    "f3_hospitalised_previously",
    "f4_c19_hospitalized",
    "f5_c19_hospitalized",
    "f6_c19_hospitalized",
    paste0(
      rep(c("f4", "f5", "f6"), each = length(CFG$emq_items)),
      "_emq_memory_",
      names(CFG$emq_items)
    ),
    paste0(
      rep(c("f4", "f5"), each = length(CFG$other_symptom_items)),
      "_symptoms_",
      CFG$other_symptom_items
    )
  )
  present_cols <- intersect(keep_cols, names(raw))
  d <- haven::zap_labels(raw[, ..present_cols]) |> data.table::setDT()
  d[, id := .I]

  d[, gen_gender := factor(gen_gender, levels = c("Female", "Male"))]
  for (col in grep("_form_created$", names(d), value = TRUE)) {
    d[, (col) := as.Date(get(col))]
  }
  sym_cols <- grep(
    "^f[0-6]_symptoms_(fatigue|memory|concentration)3w$",
    names(d),
    value = TRUE
  )
  for (col in sym_cols) {
    d[, (col) := as.integer(get(col))]
  }

  d[,
    c_age := cut(
      gen_age,
      breaks = c(18, 30, 40, 50, 60, 70, Inf),
      labels = c("18-29", "30-39", "40-49", "50-59", "60-69", "70+"),
      right = FALSE
    )
  ]
  d[,
    c_age_paf := factor(
      data.table::fcase(
        c_age == "18-29"                        , "18-29" ,
        c_age %in% c("30-39", "40-49", "50-59") , "30-59" ,
        c_age %in% c("60-69", "70+")            , "60+"
      ),
      levels = c("18-29", "30-59", "60+")
    )
  ]

  d[,
    f4_vax := data.table::fcase(
      f4_isaric_flw_cov_vacc == 0                                   , 0L ,
      f4_isaric_flw_cov_vacc == 1 & f4_isaric_flw_cov_vacc_num == 1 , 1L ,
      f4_isaric_flw_cov_vacc == 1 & f4_isaric_flw_cov_vacc_num == 2 , 2L ,
      f4_isaric_flw_cov_vacc == 1 & f4_isaric_flw_cov_vacc_num == 3 , 3L ,
      default = NA_integer_
    )
  ]
  d[,
    f4_vax := factor(
      f4_vax,
      levels = 0:3,
      labels = c("Unvaccinated", "1 dose", "2 doses", "3 or more doses")
    )
  ]
  d[,
    deriv_education := factor(
      deriv_education,
      levels = 1:5,
      labels = c(
        "Primary/lower secondary (7-10 yrs)",
        "Upper secondary (12 yrs)",
        "Higher education, <4 yrs",
        "Higher education, 4+ yrs",
        "Other"
      )
    )
  ]
  d[,
    deriv_hh_income := factor(
      deriv_hh_income,
      levels = 0:3,
      labels = c("Below 300k", "300k-600k", "600k-1000k", ">1000k")
    )
  ]
  d
}

clean_infections <- function(d) {
  d[f5_c19_ever == 0, f5_c19_diag_times := 0]
  d[f6_c19_ever == 0, f6_c19_diag_times := 0]
  d[
    !is.na(f5_isaric_flw_first_sym_dat) &
      f5_isaric_flw_first_sym_dat < f5_form_created &
      f5_c19_ever == 0,
    f5_c19_diag_times := NA
  ]
  d[
    !is.na(f6_isaric_flw_first_sym_dat) &
      f6_isaric_flw_first_sym_dat < f6_form_created &
      f6_c19_ever == 0,
    f6_c19_diag_times := NA
  ]
  d[
    !is.na(msis_last_positive) &
      msis_last_positive < f5_form_created &
      f5_c19_ever == 0,
    f5_c19_diag_times := NA
  ]
  d[
    !is.na(msis_last_positive) &
      msis_last_positive < f6_form_created &
      f6_c19_ever == 0,
    f6_c19_diag_times := NA
  ]
  d[f4_sars_cov2tested == 1 & f5_c19_ever == 0, f5_c19_diag_times := NA]
  d[f4_sars_cov2tested == 1 & f6_c19_ever == 0, f6_c19_diag_times := NA]
  d[gen_pos_self_rep == 1 & f5_c19_ever == 0, f5_c19_diag_times := NA]
  d[gen_pos_self_rep == 1 & f6_c19_ever == 0, f6_c19_diag_times := NA]
  d[f5_c19_diag_times == 999, f5_c19_diag_times := NA]
  d[f6_c19_diag_times == 999, f6_c19_diag_times := NA]

  confirmed_codes <- c(1L, 2L)
  d[,
    f5_c19_pos_reason_last := data.table::fifelse(
      f5_c19_pos_reason_last == 9,
      NA_integer_,
      as.integer(f5_c19_pos_reason_last)
    )
  ]
  d[,
    f6_c19_pos_reason_last := data.table::fifelse(
      f6_c19_pos_reason_last == 9,
      NA_integer_,
      as.integer(f6_c19_pos_reason_last)
    )
  ]
  d[,
    f5_unconfirmed := !is.na(f5_c19_diag_times) &
      f5_c19_diag_times > 0 &
      (is.na(f5_c19_pos_reason_last) |
        !(f5_c19_pos_reason_last %in% confirmed_codes))
  ]
  d[,
    f6_unconfirmed := !is.na(f6_c19_diag_times) &
      f6_c19_diag_times > 0 &
      (is.na(f6_c19_pos_reason_last) |
        !(f6_c19_pos_reason_last %in% confirmed_codes))
  ]

  d[!is.na(f5_c19_diag_times) & f5_c19_diag_times >= 4, f5_c19_diag_times := 3]
  d[!is.na(f6_c19_diag_times) & f6_c19_diag_times >= 4, f6_c19_diag_times := 3]
  d[,
    f5_c19_diag_times := factor(
      f5_c19_diag_times,
      levels = 0:3,
      labels = c("0", "1", "2", "3+")
    )
  ]
  d[,
    f6_c19_diag_times := factor(
      f6_c19_diag_times,
      levels = 0:3,
      labels = c("0", "1", "2", "3+")
    )
  ]
  d[,
    decreasing := as.integer(f6_c19_diag_times) < as.integer(f5_c19_diag_times)
  ]

  d[,
    covinteraction := data.table::fcase(
      f5_c19_diag_times == "0" & f6_c19_diag_times == "0"   , "0->0"  ,
      f5_c19_diag_times == "0" & f6_c19_diag_times == "1"   , "0->1"  ,
      f5_c19_diag_times == "0" & f6_c19_diag_times == "2"   , "0->2"  ,
      f5_c19_diag_times == "1" & f6_c19_diag_times == "1"   , "1->1"  ,
      f5_c19_diag_times == "1" & f6_c19_diag_times == "2"   , "1->2"  ,
      f5_c19_diag_times == "1" & f6_c19_diag_times == "3+"  , "1->3+" ,
      f5_c19_diag_times == "2" & f6_c19_diag_times == "2"   , "2->2"  ,
      f5_c19_diag_times == "2" & f6_c19_diag_times == "3+"  , "2->3+" ,
      f5_c19_diag_times == "3+" & f6_c19_diag_times == "3+" , "3+"    ,
      default = NA_character_
    )
  ]
  d[, covinteraction := factor(covinteraction, levels = CFG$cov_levels)]

  d[f4_c19_diag_times == 999, f4_c19_diag_times := NA]
  d[!is.na(f4_c19_diag_times) & f4_c19_diag_times >= 4, f4_c19_diag_times := 3]
  d[,
    f4_count := factor(
      f4_c19_diag_times,
      levels = 0:3,
      labels = c("0", "1", "2", "3+")
    )
  ]
  d[is.na(f4_count) & f4_sars_cov2tested == 0, f4_count := "0"]

  d[,
    f3_count := factor(
      data.table::fcase(
        f3_sars_cov2tested == 1L                   , "1" ,
        f3_sars_cov2tested %in% c(0L, 2L, 3L, 31L) , "0" ,
        default = NA_character_
      ),
      levels = c("0", "1", "2", "3+")
    )
  ]
  invisible(d)
}

clean_scores <- function(d) {
  derive_combined3w(d)

  for (w in c("f4", "f5", "f6")) {
    for (i in seq_along(CFG$emq_items)) {
      raw_col <- paste0(w, "_emq_memory_", names(CFG$emq_items)[i])
      v <- as.numeric(d[[raw_col]])
      d[,
        (sprintf("%s_emqscore%02d", w, i)) := data.table::fifelse(
          v %in% 0:4,
          v,
          NA_real_
        )
      ]
      d[, (raw_col) := NULL]
    }
  }
  derive_emq_items(d)

  d[,
    f6_cal_year := factor(
      as.integer(format(f6_form_created, "%Y")),
      levels = c(2024L, 2025L, 2026L)
    )
  ]

  hosp_cols <- intersect(
    c(
      "b_hospitalised",
      "b_hospitalised_previously",
      "f1_hospitalised",
      "f1_hospitalised_previously",
      "f2_hospitalised",
      "f2_hospitalized_sars_co_v2",
      "f3_hospitalised_previously",
      "f4_c19_hospitalized",
      "f5_c19_hospitalized",
      "f6_c19_hospitalized"
    ),
    names(d)
  )
  d[,
    ever_hospitalized := rowSums(.SD == 1, na.rm = TRUE) > 0,
    .SDcols = hosp_cols
  ]
  invisible(d)
}

clean_timing <- function(d) {
  d[,
    t_f5_to_f6 := as.numeric(difftime(
      f6_form_created,
      f5_isaric_flw_first_sym_dat,
      units = "days"
    )) /
      365.25
  ]
  d[!is.na(t_f5_to_f6), t_f5_to_f6 := pmax(t_f5_to_f6, 0)]
  d[,
    t_f6_to_f6 := as.numeric(difftime(
      f6_form_created,
      f6_isaric_flw_first_sym_dat,
      units = "days"
    )) /
      365.25
  ]
  d[!is.na(t_f6_to_f6), t_f6_to_f6 := pmax(t_f6_to_f6, 0)]
  d[,
    t_last := data.table::fcase(
      !is.na(t_f5_to_f6) & !is.na(t_f6_to_f6) , pmin(t_f5_to_f6, t_f6_to_f6) ,
      !is.na(t_f6_to_f6)                      , t_f6_to_f6                   ,
      !is.na(t_f5_to_f6)                      , t_f5_to_f6                   ,
      default = NA_real_
    )
  ]
  d[
    covinteraction %in%
      c("1->2", "1->3+", "2->3+") &
      is.na(f6_isaric_flw_first_sym_dat),
    t_last := NA_real_
  ]
  d[covinteraction == "0->0", t_last := 0]
  d[,
    any_infection := as.numeric(
      !is.na(covinteraction) & covinteraction != "0->0"
    )
  ]

  pandemic_start <- as.Date("2020-02-15")
  d[,
    infection_pre_pandemic := ((!is.na(f5_isaric_flw_first_sym_dat) &
      f5_isaric_flw_first_sym_dat < pandemic_start) |
      (!is.na(f6_isaric_flw_first_sym_dat) &
        f6_isaric_flw_first_sym_dat < pandemic_start))
  ]

  for (w in c("f4", "f5")) {
    x <- do.call(
      cbind,
      lapply(paste0(w, "_symptoms_", CFG$other_symptom_items), function(k) {
        as.numeric(d[[k]])
      })
    )
    x[!(x %in% c(0, 1))] <- NA
    d[,
      (paste0("n_other_", w)) := data.table::fifelse(
        rowSums(!is.na(x)) == 0,
        NA_integer_,
        as.integer(rowSums(x == 1, na.rm = TRUE))
      )
    ]
    d[, (paste0("oth_", w)) := factor(pmin(get(paste0("n_other_", w)), 5L))]
  }
  d[, f5_cal_year := factor(format(f5_form_created, "%Y"))]
  d[, any_infection_f5 := as.numeric(f5_c19_diag_times != "0")]
  d[,
    t_last_f5 := as.numeric(difftime(
      f5_form_created,
      f5_isaric_flw_first_sym_dat,
      units = "days"
    )) /
      365.25
  ]
  d[!is.na(t_last_f5), t_last_f5 := pmax(t_last_f5, 0)]
  d[any_infection_f5 == 0, t_last_f5 := 0]
  d[,
    early := covinteraction %in%
      c("0->1", "0->2", "1->2", "1->3+", "2->3+") &
      !is.na(f6_isaric_flw_first_sym_dat) &
      f6_isaric_flw_first_sym_dat < f5_form_created
  ]
  d[, recent_f5 := any_infection_f5 == 1 & !is.na(t_last_f5) & t_last_f5 < 0.5]
  invisible(d)
}

derive_emq_items <- function(d) {
  for (w in c("f4", "f5", "f6")) {
    for (k in CFG$emq_cuts) {
      for (i in seq_along(CFG$emq_items)) {
        score <- d[[sprintf("%s_emqscore%02d", w, i)]]
        d[, (sprintf("%s_emq%02dc%d", w, i, k)) := as.integer(score >= k)]
      }
    }
  }
  invisible(d)
}

derive_combined3w <- function(d) {
  for (w in c("f4", "f5", "f6")) {
    fat <- paste0(w, "_symptoms_fatigue3w")
    mem <- paste0(w, "_symptoms_memory3w")
    con <- paste0(w, "_symptoms_concentration3w")
    comb <- paste0(w, "_symptoms_combined3w")
    d[,
      (comb) := data.table::fifelse(
        !is.na(get(fat)) & !is.na(get(mem)) & !is.na(get(con)),
        as.integer(get(fat) == 1 | get(mem) == 1 | get(con) == 1),
        NA_integer_
      )
    ]
  }
  invisible(d)
}
data_cohort <- function(d, arm) {
  missing_covariates <- paste0(
    "is.na(",
    CFG$confounder_cols,
    ")",
    collapse = " | "
  )
  cp <- cohort::CohortPipeline$new(d)
  cp$exclude_and_track("root", "Missing gender", "is.na(gen_gender)")
  cp$exclude_and_track(
    "root",
    "Missing age or under 18",
    "is.na(gen_age) | gen_age < 18"
  )
  cp$exclude_and_track(
    "root",
    "Ever hospitalized for COVID-19",
    "ever_hospitalized == TRUE"
  )

  cp$new_cohort("bss_vaxany", from = "root")
  cp$exclude_and_track(
    "bss_vaxany",
    "Did not complete F5",
    "is.na(f5_form_created)"
  )
  cp$exclude_and_track(
    "bss_vaxany",
    "Did not complete F6",
    "is.na(f6_form_created)"
  )
  cp$exclude_and_track(
    "bss_vaxany",
    "Decreasing infection count",
    "decreasing == TRUE"
  )
  cp$exclude_and_track(
    "bss_vaxany",
    "0->3+ trajectory (too few participants)",
    "f5_c19_diag_times == '0' & f6_c19_diag_times == '3+'"
  )
  cp$exclude_and_track(
    "bss_vaxany",
    "Missing COVID information (F5 or F6)",
    "is.na(covinteraction)"
  )
  cp$exclude_and_track(
    "bss_vaxany",
    "Reported infection before February 15, 2020",
    "infection_pre_pandemic == TRUE"
  )

  if (arm == "bss_vaxany_cc") {
    cp$new_cohort("bss_vaxany_cc", from = "bss_vaxany")
    cp$exclude_and_track(
      "bss_vaxany_cc",
      "Missing covariates",
      missing_covariates
    )
    return(cp)
  }

  cp$new_cohort("bss_vax2p_mi", from = "bss_vaxany")
  cp$exclude_and_track(
    "bss_vax2p_mi",
    "< 2 vaccine doses or missing vaccination data at F4",
    "is.na(f4_vax) | !(f4_vax %in% c('2 doses', '3 or more doses'))"
  )
  if (arm == "bss_vax2p_mi") {
    return(cp)
  }

  cp$new_cohort("bss_vax2p_cc", from = "bss_vax2p_mi")
  cp$exclude_and_track("bss_vax2p_cc", "Missing covariates", missing_covariates)
  if (arm == "bss_vax2p_cc") {
    return(cp)
  }

  cp$new_cohort("bss_confirmed_cc", from = "bss_vax2p_cc")
  cp$exclude_and_track(
    "bss_confirmed_cc",
    "Unconfirmed COVID diagnosis",
    "f5_unconfirmed == TRUE | f6_unconfirmed == TRUE"
  )
  if (arm != "bss_confirmed_cc") {
    stop("Unknown arm ", arm, ".", call. = FALSE)
  }
  cp
}
FAKE_OTHER_SYMPTOM_COLS <- paste0(
  rep(c("f4", "f5"), each = 10L),
  "_symptoms_",
  c(
    "fever3w",
    "highfever3w",
    "dyspnea3w",
    "cough3w",
    "musclepain3w",
    "sorethroat3w",
    "smelltaste3w",
    "nasalsymptoms3w",
    "headache3w",
    "abdominal3w"
  )
)

FAKE_EMQ_COLS <- sprintf("gen_%s_emq_score_sum", c("f4", "f5", "f6"))

FAKE_EMQ_ITEM_COLS <- paste0(
  rep(c("f4", "f5", "f6"), each = 13L),
  "_emq_memory_",
  c(
    "ret_taskchecking",
    "ret_times",
    "ret_told",
    "fac_reading",
    "ret_tongue",
    "ret_plannedtasks",
    "ret_details",
    "att_conversation",
    "att_stories",
    "ret_messages",
    "att_mixing",
    "fac_misplacement",
    "att_repeating"
  )
)

make_fake_raw <- function(n = 6000L, seed = 1L, edge_rows = TRUE) {
  set.seed(seed)
  rdate <- function(k, from, to) {
    as.Date(from) +
      sample.int(as.integer(as.Date(to) - as.Date(from)), k, replace = TRUE)
  }
  na_mask <- function(x, p) {
    x[runif(length(x)) < p] <- NA
    x
  }

  scenarios <- c(
    "0->0",
    "0->1",
    "0->2",
    "1->1",
    "1->2",
    "1->3+",
    "2->2",
    "2->3+",
    "3+",
    "decreasing",
    "missing"
  )
  probs <- c(0.34, 0.10, 0.05, 0.12, 0.07, 0.04, 0.06, 0.03, 0.03, 0.06, 0.10)
  sc <- sample(scenarios, n, replace = TRUE, prob = probs)

  f5_int <- fcase(
    sc %in% c("0->0", "0->1", "0->2")        , 0L ,
    sc %in% c("1->1", "1->2", "1->3+")       , 1L ,
    sc %in% c("2->2", "2->3+", "decreasing") , 2L ,
    sc == "3+"                               , 4L ,
    sc == "missing"                          , 1L ,
    default = 0L
  )
  f6_int <- fcase(
    sc == "0->0"                      ,   0L ,
    sc %in% c("0->1", "1->1")         ,   1L ,
    sc %in% c("0->2", "1->2", "2->2") ,   2L ,
    sc %in% c("1->3+", "2->3+", "3+") ,   4L ,
    sc == "decreasing"                ,   1L ,
    sc == "missing"                   , 999L ,
    default = 0L
  )
  f5_ever <- as.integer(f5_int >= 1L)
  f6_ever <- as.integer(f6_int >= 1L | sc == "missing")

  f4_int <- pmin(f5_int, 3L)
  f4_int[runif(n) < 0.20] <- 999L

  f6_form <- rdate(n, "2024-01-01", "2026-03-31")
  f5_form <- f6_form - sample(120:520, n, replace = TRUE)

  infected_f6 <- f6_int >= 1L & sc != "missing"
  infected_f5 <- f5_int >= 1L
  f6_sym <- as.Date(rep(NA_real_, n), origin = "1970-01-01")
  f5_sym <- as.Date(rep(NA_real_, n), origin = "1970-01-01")
  f6_sym[infected_f6] <- f6_form[infected_f6] -
    sample(30:1700, sum(infected_f6), replace = TRUE)
  f5_sym[infected_f5] <- f5_form[infected_f5] -
    sample(30:900, sum(infected_f5), replace = TRUE)
  prepand <- which(infected_f6)
  prepand <- prepand[runif(length(prepand)) < 0.03]
  f6_sym[prepand] <- as.Date("2019-06-01") +
    sample(0:120, length(prepand), replace = TRUE)

  sym <- function(p) rbinom(n, 1L, p)
  f3_fat <- sym(0.12)
  f3_mem <- sym(0.08)
  f3_con <- sym(0.08)
  f4_fat <- sym(0.13)
  f4_mem <- sym(0.10)
  f4_con <- sym(0.10)
  f5_fat <- sym(0.16)
  f5_mem <- sym(0.11)
  f5_con <- sym(0.11)
  f6_fat <- sym(0.18)
  f6_mem <- sym(0.12)
  f6_con <- sym(0.12)

  d <- data.table(
    gen_age = na_mask(sample(16:84, n, replace = TRUE), 0.01),
    gen_gender = na_mask(
      sample(c("Female", "Male"), n, replace = TRUE, prob = c(0.6, 0.4)),
      0.01
    ),

    f3_symptoms_fatigue3w = f3_fat,
    f3_symptoms_memory3w = f3_mem,
    f3_symptoms_concentration3w = f3_con,
    f4_symptoms_fatigue3w = f4_fat,
    f4_symptoms_memory3w = f4_mem,
    f4_symptoms_concentration3w = f4_con,
    f5_symptoms_fatigue3w = f5_fat,
    f5_symptoms_memory3w = f5_mem,
    f5_symptoms_concentration3w = f5_con,
    f6_symptoms_fatigue3w = na_mask(f6_fat, 0.03),
    f6_symptoms_memory3w = na_mask(f6_mem, 0.03),
    f6_symptoms_concentration3w = na_mask(f6_con, 0.03),
    f6_symptoms_anxiety3w = na_mask(sym(0.06), 0.03),

    f0_form_created = f5_form - 900,
    f1_form_created = f5_form - 720,
    f2_form_created = f5_form - 540,
    f3_form_created = f5_form - 360,
    f4_form_created = f5_form - 180,
    f5_form_created = na_mask(f5_form, 0.05),
    f6_form_created = na_mask(f6_form, 0.05),

    f5_c19_ever = f5_ever,
    f6_c19_ever = f6_ever,
    f4_c19_diag_times = f4_int,
    f5_c19_diag_times = f5_int,
    f6_c19_diag_times = f6_int,

    msis_last_positive = as.Date(rep(NA_real_, n), origin = "1970-01-01"),
    f3_sars_cov2tested = sample(
      c(0L, 1L, 2L, 3L, 31L, 999L),
      n,
      replace = TRUE,
      prob = c(0.45, 0.05, 0.02, 0.40, 0.03, 0.05)
    ),
    f4_sars_cov2tested = sample(
      c(0L, 1L, NA),
      n,
      replace = TRUE,
      prob = c(0.6, 0.3, 0.1)
    ),
    gen_pos_self_rep = sample(
      c(0L, 1L, NA),
      n,
      replace = TRUE,
      prob = c(0.7, 0.2, 0.1)
    ),

    f5_isaric_flw_first_sym_dat = f5_sym,
    f6_isaric_flw_first_sym_dat = f6_sym,

    f5_c19_pos_reason_last = sample(
      c(1L, 2L, 3L, 9L, NA),
      n,
      replace = TRUE,
      prob = c(0.4, 0.2, 0.2, 0.1, 0.1)
    ),
    f6_c19_pos_reason_last = sample(
      c(1L, 2L, 3L, 9L, NA),
      n,
      replace = TRUE,
      prob = c(0.4, 0.2, 0.2, 0.1, 0.1)
    ),

    f4_isaric_flw_cov_vacc = sample(
      c(0L, 1L, NA),
      n,
      replace = TRUE,
      prob = c(0.12, 0.83, 0.05)
    ),
    f4_isaric_flw_cov_vacc_num = sample(
      c(1L, 2L, 3L),
      n,
      replace = TRUE,
      prob = c(0.15, 0.45, 0.40)
    ),

    deriv_education = na_mask(sample(1:5, n, replace = TRUE), 0.12),
    deriv_hh_income = na_mask(sample(0:3, n, replace = TRUE), 0.12),
    deriv_chron_sum = na_mask(sample(0:5, n, replace = TRUE), 0.10),

    b_hospitalised = 0L,
    b_hospitalised_previously = 0L,
    f1_hospitalised = 0L,
    f1_hospitalised_previously = 0L,
    f2_hospitalised = 0L,
    f2_hospitalized_sars_co_v2 = 0L,
    f3_hospitalised_previously = 0L,
    f4_c19_hospitalized = sample(
      c(0L, 1L),
      n,
      replace = TRUE,
      prob = c(0.97, 0.03)
    ),
    f5_c19_hospitalized = 0L,
    f6_c19_hospitalized = 0L
  )
  withr::with_preserve_seed({
    set.seed(seed + 100000L)
    for (k in FAKE_OTHER_SYMPTOM_COLS) {
      x <- rbinom(n, 1L, 0.10)
      u <- runif(n)
      x[u < 0.05] <- NA
      x[u >= 0.05 & u < 0.07] <- 999L
      d[, (k) := x]
    }
    set.seed(seed + 200000L)
    for (k in FAKE_EMQ_COLS) {
      x <- pmin(as.integer(rnbinom(n, size = 3, mu = 14)), 52L)
      x[runif(n) < 0.05] <- 999L
      d[, (k) := x]
    }
    set.seed(seed + 300000L)
    for (k in FAKE_EMQ_ITEM_COLS) {
      x <- sample(0:4, n, replace = TRUE)
      x[runif(n) < 0.05] <- 999L
      d[, (k) := x]
    }
  })
  if (edge_rows) {
    d <- rbind(d, fake_edge_rows(), use.names = TRUE)
  }
  d[]
}

FAKE_EMQ_ITEM_EDGE <- c(-1L, 5L, 999L, 0L, 1L, 2L, 3L, 4L, 999L, 4L)

fake_edge_rows <- function() {
  case <- rep(
    c("0->3+", "vax_num_na", "vax_na", "f6_date_na", "f5_date_na"),
    each = 2L
  )
  k <- length(case)
  f5_form <- rep(as.Date(c("2024-09-02", "2024-10-01")), 5L)
  f6_form <- rep(as.Date(c("2025-09-01", "2025-10-15")), 5L)
  sym <- rep(c(0L, 1L), 5L)
  f5_int <- fcase(
    case %in% c("0->3+", "vax_num_na", "vax_na") , 0L ,
    default = 1L
  )
  f6_int <- fcase(
    case == "0->3+"                     , 4L ,
    case %in% c("vax_num_na", "vax_na") , 0L ,
    default = 2L
  )
  no_date <- as.Date(rep(NA_real_, k), origin = "1970-01-01")
  f5_sym <- no_date
  f6_sym <- no_date
  has_f5 <- case == "f6_date_na"
  f5_sym[has_f5] <- f5_form[has_f5] - 100L
  has_f6 <- case %in% c("0->3+", "f5_date_na")
  f6_sym[has_f6] <- f6_form[has_f6] - 60L
  data.table(
    gen_age = rep(c(45L, 62L), 5L),
    gen_gender = rep(c("Female", "Male"), 5L),
    f3_symptoms_fatigue3w = sym,
    f3_symptoms_memory3w = sym,
    f3_symptoms_concentration3w = sym,
    f4_symptoms_fatigue3w = sym,
    f4_symptoms_memory3w = sym,
    f4_symptoms_concentration3w = sym,
    f5_symptoms_fatigue3w = sym,
    f5_symptoms_memory3w = sym,
    f5_symptoms_concentration3w = sym,
    f6_symptoms_fatigue3w = sym,
    f6_symptoms_memory3w = sym,
    f6_symptoms_concentration3w = sym,
    f6_symptoms_anxiety3w = 0L,
    f0_form_created = f5_form - 900,
    f1_form_created = f5_form - 720,
    f2_form_created = f5_form - 540,
    f3_form_created = f5_form - 360,
    f4_form_created = f5_form - 180,
    f5_form_created = f5_form,
    f6_form_created = f6_form,
    f5_c19_ever = as.integer(f5_int >= 1L),
    f6_c19_ever = as.integer(f6_int >= 1L),
    f4_c19_diag_times = pmin(f5_int, 3L),
    f5_c19_diag_times = f5_int,
    f6_c19_diag_times = f6_int,
    msis_last_positive = no_date,
    f3_sars_cov2tested = 0L,
    f4_sars_cov2tested = 0L,
    gen_pos_self_rep = 0L,
    f5_isaric_flw_first_sym_dat = f5_sym,
    f6_isaric_flw_first_sym_dat = f6_sym,
    f5_c19_pos_reason_last = 1L,
    f6_c19_pos_reason_last = 1L,
    f4_isaric_flw_cov_vacc = fifelse(case == "vax_na", NA_integer_, 1L),
    f4_isaric_flw_cov_vacc_num = fifelse(
      case %in% c("vax_num_na", "vax_na"),
      NA_integer_,
      2L
    ),
    deriv_education = 3L,
    deriv_hh_income = 2L,
    deriv_chron_sum = 0L,
    b_hospitalised = 0L,
    b_hospitalised_previously = 0L,
    f1_hospitalised = 0L,
    f1_hospitalised_previously = 0L,
    f2_hospitalised = 0L,
    f2_hospitalized_sars_co_v2 = 0L,
    f3_hospitalised_previously = 0L,
    f4_c19_hospitalized = 0L,
    f5_c19_hospitalized = 0L,
    f6_c19_hospitalized = 0L
  )[, (FAKE_OTHER_SYMPTOM_COLS) := 0L][, (FAKE_EMQ_COLS) := 10L][,
    (FAKE_EMQ_ITEM_COLS) := FAKE_EMQ_ITEM_EDGE
  ][]
}

PLANTED <- list(
  b0 = 0.10,
  W0 = 0.08,
  tau = 2.5,
  gamma = 0.15,
  lvl = c(0, 0.04, 0.07, 0.04, 0.07, 0.10, 0.07, 0.10, 0.10),
  f5_prob = c(0.10, 0.30, 0.50, 0.65),
  age = c(-0.02, -0.01, 0, 0.01, 0.02, 0.03),
  edu = c(0.03, 0.01, 0, -0.01, 0.02),
  inc = c(0.03, 0.01, 0, -0.01),
  gen = c(0, 0.03),
  chron = 0.01,
  year = c(0.02, 0.01, 0)
)
NULL_DGP <- utils::modifyList(
  PLANTED,
  list(lvl = rep(0, 9L), W0 = 0, f5_prob = rep(0.10, 4L))
)

PLANTED_PAF <- list(b = 0.6, delta = 0.08, p_inf = c(0.15, 0.40))

FAKE_N <- c(planted = 20000L, planted_paf = 10000L, null = 20000L)

make_scenario_raw <- function(scenario) {
  if (scenario == "known") {
    return(known_raw())
  }
  a <- switch(
    scenario,
    planted = planted_rows(FAKE_N[["planted"]], PLANTED),
    null = planted_rows(FAKE_N[["null"]], NULL_DGP),
    planted_paf = planted_paf_rows(FAKE_N[["planted_paf"]], PLANTED_PAF)
  )
  need(!is.null(a), paste0("make_scenario_raw: no scenario ", scenario, "."))
  fake_raw_from(a)
}

planted_rows <- function(n, p) {
  cv <- sample(CFG$cov_levels, n, replace = TRUE)
  k <- match(cv, CFG$cov_levels)
  origin <- match(COV_TAXONOMY$f5_count[k], c("0", "1", "2", "3+"))
  inf <- as.numeric(cv != "0->0")
  t_last <- inf * stats::runif(n, 0, 3)
  a <- data.table::data.table(
    cv = cv,
    t_last = t_last,
    t_last_f5 = stats::runif(n, 0.05, 0.9),
    f4_n = 0L,
    age = sample(6L, n, replace = TRUE),
    edu = sample(5L, n, replace = TRUE),
    inc = sample(4L, n, replace = TRUE),
    gen = sample(2L, n, replace = TRUE),
    chron = sample(0:5, n, replace = TRUE),
    year = sample(3L, n, replace = TRUE)
  )
  a[, y5 := stats::rbinom(n, 1L, p$f5_prob[origin])]
  mu <- p$b0 +
    p$lvl[k] +
    p$gamma * a$y5 +
    p$W0 * exp(-t_last / p$tau) * inf +
    p$age[a$age] +
    p$edu[a$edu] +
    p$inc[a$inc] +
    p$gen[a$gen] +
    p$chron * a$chron +
    p$year[a$year]
  a[, y6 := stats::rbinom(n, 1L, pmin(pmax(mu, 0.02), 0.95))]
  a[, y4 := stats::rbinom(n, 1L, 0.10)]
  add_arm_rows(a)
}

planted_paf_rows <- function(n, p) {
  n_x <- n %/% 5L
  cv_x <- c("1->1", "1->2", "2->2", "2->3+", "3+")
  u <- stats::rbinom(n + n_x, 1L, 0.5)
  inf <- c(
    stats::rbinom(n, 3L, p$p_inf[u[seq_len(n)] + 1L]),
    rep(0L, n_x)
  )
  cv <- c(
    c("0->0", "0->1", "0->2", "1->3+")[inf[seq_len(n)] + 1L],
    rep(cv_x, length.out = n_x)
  )
  k <- match(cv, CFG$cov_levels)
  f6 <- match(COV_TAXONOMY$f6_count[k], c("0", "1", "2", "3+")) - 1L
  f4 <- c(
    rep(0L, n),
    match(COV_TAXONOMY$f5_count[k[-seq_len(n)]], c("0", "1", "2", "3+")) - 1L
  )
  a <- data.table::data.table(
    cv = cv,
    t_last = (cv != "0->0") * stats::runif(n + n_x, 0, 3),
    t_last_f5 = stats::runif(n + n_x, 0.05, 0.9),
    f4_n = f4,
    age = sample(6L, n + n_x, replace = TRUE),
    edu = sample(5L, n + n_x, replace = TRUE),
    inc = sample(4L, n + n_x, replace = TRUE),
    gen = sample(2L, n + n_x, replace = TRUE),
    chron = sample(0:3, n + n_x, replace = TRUE),
    year = sample(3L, n + n_x, replace = TRUE)
  )
  base <- 0.05 + 0.01 * (a$age - 1L) + p$b * u
  a[, y4 := stats::rbinom(.N, 1L, base)]
  a[, y5 := stats::rbinom(.N, 1L, base)]
  a[, y6 := stats::rbinom(.N, 1L, base + p$delta * f6)]
  add_arm_rows(a)
}

add_arm_rows <- function(a) {
  a[stats::runif(.N) < 0.85, inc := NA]
  a[,
    doses := sample(
      c(1L, 2L, 3L),
      .N,
      replace = TRUE,
      prob = c(0.1, 0.45, 0.45)
    )
  ]
  a[, reason := sample(c(1L, 3L), .N, replace = TRUE, prob = c(0.9, 0.1))]
  a[, day := sample(0:270, .N, replace = TRUE)]
  a
}

KNOWN_Y <- c(4L, 8L, 11L, 6L, 12L, 18L, 9L, 16L, 10L)

known_rows <- function() {
  j <- seq_len(24L)
  prof <- data.table::data.table(
    pos = j,
    t_days = c(30L + 42L * 0:5, 285L + 23L * 0:11, 600L + 80L * 0:5),
    age = rep(1:6, 4L),
    gen = rep(rep(1:2, each = 6L), 2L),
    edu = (j - 1L) %% 5L + 1L,
    inc = ((j - 1L) %/% 2L) %% 4L + 1L,
    chron = (5L * j) %% 7L %% 6L,
    year = (j - 1L) %/% 8L + 1L,
    y4 = as.integer(j %% 3L == 0L),
    y5 = as.integer(j %% 4L == 0L),
    day = 10L * (j - 1L)
  )
  a <- prof[rep(j, length(CFG$cov_levels))]
  a[, cv := rep(CFG$cov_levels, each = length(j))]
  a[, y6 := as.integer(pos <= KNOWN_Y[match(cv, CFG$cov_levels)])]
  a[, t_last := (cv != "0->0") * t_days / 365.25]
  a[, t_last_f5 := 15 * pos / 365.25]
  a[, `:=`(f4_n = 0L, doses = 2L, reason = 1L)]
  a
}

known_raw <- function() {
  d <- fake_raw_from(known_rows())
  step <- rep(
    c("sex", "age", "hosp", "f5", "f6", "decr", "0->3+", "na", "pre", "dose"),
    c(2L, 3L, 1L, 1L, 2L, 1L, 1L, 2L, 1L, 3L)
  )
  x <- d[rep(1L, length(step))]
  x[step == "sex", gen_gender := NA]
  x[step == "age", gen_age := 17L]
  x[step == "hosp", f4_c19_hospitalized := 1L]
  x[step == "f5", f5_form_created := NA]
  x[step == "f6", f6_form_created := NA]
  x[step == "decr", `:=`(f5_c19_diag_times = 2L, f6_c19_diag_times = 1L)]
  x[step == "0->3+", f6_c19_diag_times := 3L]
  x[step == "na", f6_c19_diag_times := 999L]
  x[step == "pre", f6_c19_diag_times := 1L]
  x[step == "pre", f6_isaric_flw_first_sym_dat := as.Date("2019-12-01")]
  x[step == "dose", `:=`(f4_isaric_flw_cov_vacc_num = 1L, deriv_education = NA)]
  x[, f5_c19_ever := as.integer(f5_c19_diag_times > 0L)]
  x[, f6_c19_ever := as.integer(f6_c19_diag_times > 0L)]
  rbind(d, x)
}

fake_raw_from <- function(a) {
  n <- nrow(a)
  k <- match(a$cv, CFG$cov_levels)
  f5_n <- match(COV_TAXONOMY$f5_count[k], c("0", "1", "2", "3+")) - 1L
  f6_n <- match(COV_TAXONOMY$f6_count[k], c("0", "1", "2", "3+")) - 1L
  f6_form <- as.Date(sprintf("%d-03-01", 2023L + a$year)) + a$day
  f5_form <- f6_form - 400L
  no_date <- as.Date(rep(NA_real_, n))
  f6_sym <- no_date
  f6_sym[f6_n > 0L] <- (f6_form - round(a$t_last * 365.25))[f6_n > 0L]
  f5_sym <- no_date
  f5_sym[f5_n > 0L] <- (pmin(f5_form, f6_sym) - round(a$t_last_f5 * 365.25))[
    f5_n > 0L
  ]
  sym <- function(p) stats::rbinom(n, 1L, p)
  d <- data.table::data.table(
    gen_age = c(18L, 30L, 40L, 50L, 60L, 70L)[a$age] + seq_len(n) %% 10L,
    gen_gender = c("Female", "Male")[a$gen],
    f3_symptoms_fatigue3w = sym(0.12),
    f3_symptoms_memory3w = sym(0.08),
    f3_symptoms_concentration3w = sym(0.08),
    f4_symptoms_fatigue3w = a$y4,
    f4_symptoms_memory3w = a$y4,
    f4_symptoms_concentration3w = a$y4,
    f5_symptoms_fatigue3w = a$y5,
    f5_symptoms_memory3w = a$y5,
    f5_symptoms_concentration3w = a$y5,
    f6_symptoms_fatigue3w = a$y6,
    f6_symptoms_memory3w = a$y6,
    f6_symptoms_concentration3w = a$y6,
    f6_symptoms_anxiety3w = sym(0.06),
    f0_form_created = f5_form - 900,
    f1_form_created = f5_form - 720,
    f2_form_created = f5_form - 540,
    f3_form_created = f5_form - 360,
    f4_form_created = f5_form - 180,
    f5_form_created = f5_form,
    f6_form_created = f6_form,
    f5_c19_ever = as.integer(f5_n > 0L),
    f6_c19_ever = as.integer(f6_n > 0L),
    f4_c19_diag_times = a$f4_n,
    f5_c19_diag_times = f5_n,
    f6_c19_diag_times = f6_n,
    msis_last_positive = no_date,
    f3_sars_cov2tested = 0L,
    f4_sars_cov2tested = 0L,
    gen_pos_self_rep = 0L,
    f5_isaric_flw_first_sym_dat = f5_sym,
    f6_isaric_flw_first_sym_dat = f6_sym,
    f5_c19_pos_reason_last = a$reason,
    f6_c19_pos_reason_last = a$reason,
    f4_isaric_flw_cov_vacc = 1L,
    f4_isaric_flw_cov_vacc_num = a$doses,
    deriv_education = a$edu,
    deriv_hh_income = a$inc - 1L,
    deriv_chron_sum = a$chron,
    b_hospitalised = 0L,
    b_hospitalised_previously = 0L,
    f1_hospitalised = 0L,
    f1_hospitalised_previously = 0L,
    f2_hospitalised = 0L,
    f2_hospitalized_sars_co_v2 = 0L,
    f3_hospitalised_previously = 0L,
    f4_c19_hospitalized = 0L,
    f5_c19_hospitalized = 0L,
    f6_c19_hospitalized = 0L
  )
  fake_raw_items(d)
}

fake_raw_items <- function(d) {
  n <- nrow(d)
  for (k in FAKE_OTHER_SYMPTOM_COLS) {
    x <- stats::rbinom(n, 1L, 0.10)
    u <- stats::runif(n)
    x[u < 0.05] <- NA
    x[u >= 0.05 & u < 0.07] <- 999L
    d[, (k) := x]
  }
  for (k in FAKE_EMQ_COLS) {
    d[, (k) := pmin(as.integer(stats::rnbinom(n, size = 3, mu = 14)), 52L)]
  }
  for (k in FAKE_EMQ_ITEM_COLS) {
    x <- sample(0:4, n, replace = TRUE)
    x[stats::runif(n) < 0.05] <- 999L
    d[, (k) := x]
  }
  d[]
}
data_raw <- function(scenario, sim, dir = pbn::folder("main")) {
  if (scenario != "real") {
    return(make_scenario_raw(scenario))
  }
  files <- c(CFG$data_file, sub("\\.qs$", ".qs2", CFG$data_file))
  found <- files[file.exists(file.path(dir, files))]
  if (length(found) != 1) {
    stop(
      "The folder main MUST hold exactly one of ",
      paste(files, collapse = " and "),
      ". It holds ",
      length(found),
      ".",
      call. = FALSE
    )
  }
  path <- file.path(dir, found)
  if (grepl("\\.qs$", found)) {
    return(qs::qread(path))
  }
  qs2::qs_read(path)
}

kind_table <- function(x, slot) {
  data.table::rbindlist(lapply(x, function(r) {
    if (is.null(r[[slot]])) {
      return(NULL)
    }
    cbind(data.table::data.table(arm = r$arm, outcome = r$outcome), r[[slot]])
  }))
}

within_tol <- function(assertion, observed, expected, tol) {
  data.frame(
    assertion = assertion,
    expected = sprintf("%.6g +/- %.3g", expected, tol),
    observed = observed,
    pass = is.finite(observed) & abs(observed - expected) <= tol
  )
}

planted_truth <- function(cv, t) {
  lvl <- c(0, 0.04, 0.07, 0.04, 0.07, 0.10, 0.07, 0.10, 0.10)
  inf <- as.numeric(cv != "0->0")
  0.10 + lvl[match(cv, CFG$cov_levels)] + 0.08 * exp(-t / 2.5) * inf
}

prep_fit_dd <- function(dd, cfg = CFG) {
  dd <- data.table::copy(dd)
  dd$covinteraction <- droplevels(dd$covinteraction)
  keep_vars <- c(
    "y",
    "covinteraction",
    "f5_outcome",
    "c_age",
    "deriv_education",
    "deriv_hh_income",
    "gen_gender",
    "deriv_chron_sum",
    "f6_cal_year",
    "t_last",
    "any_infection"
  )
  dd[stats::complete.cases(dd[, ..keep_vars])]
}

fit_waning_model <- function(dd, outcome_label = NA_character_, cfg = CFG) {
  dd <- prep_fit_dd(dd, cfg)
  frm <- stats::as.formula(paste("y ~", cfg$model_rhs_contrasts))
  fit <- mgcv::gam(frm, data = dd, method = "REML", select = cfg$gam_select)
  list(fit = fit, dd = dd, frm = frm, outcome = outcome_label)
}

make_ref_row <- function(dd, cv, t_val, cfg = CFG) {
  rp <- cfg$ref_profile
  data.table::data.table(
    covinteraction = factor(cv, levels = levels(dd$covinteraction)),
    t_last = t_val,
    any_infection = if (cv == "0->0") 0 else 1,
    f5_outcome = rp$f5_outcome,
    c_age = factor(rp$c_age, levels = levels(dd$c_age)),
    deriv_education = factor(
      rp$deriv_education,
      levels = levels(dd$deriv_education)
    ),
    deriv_hh_income = factor(
      rp$deriv_hh_income,
      levels = levels(dd$deriv_hh_income)
    ),
    gen_gender = factor(rp$gen_gender, levels = levels(dd$gen_gender)),
    deriv_chron_sum = rp$deriv_chron_sum,
    f6_cal_year = factor(rp$f6_cal_year, levels = levels(dd$f6_cal_year))
  )
}

lpmatrix_excess_se <- function(fit, grid, ref_row, V) {
  X_grid <- stats::predict(fit, newdata = grid, type = "lpmatrix")
  X_ref <- stats::predict(fit, newdata = ref_row, type = "lpmatrix")
  D <- sweep(X_grid, 2, as.numeric(X_ref[1L, ]), "-")
  sqrt(pmax(rowSums((D %*% V) * D), 0))
}

ref_preds_and_contrasts <- function(fit, dd, V, cfg = CFG) {
  levs <- levels(dd$covinteraction)
  pt_rows <- data.table::rbindlist(lapply(levs, function(cv) {
    make_ref_row(dd, cv, if (cv == "0->0") 0 else cfg$traj_eval_years, cfg)
  }))
  nd <- as.data.frame(pt_rows)
  mp <- marginaleffects::predictions(fit, newdata = nd, vcov = V)
  preds_t1 <- data.table::data.table(
    covinteraction = as.character(pt_rows$covinteraction),
    t_last = pt_rows$t_last,
    pred = mp$estimate,
    se = mp$std.error
  )
  valid <- Filter(function(m) m$a %in% levs && m$b %in% levs, cfg$contrasts_def)
  list(
    pt_rows = pt_rows,
    preds_t1 = preds_t1,
    contrasts = step_contrasts(fit, pt_rows, valid, V)
  )
}

step_contrasts <- function(fit, pt_rows, valid, V) {
  if (length(valid) == 0L) {
    return(data.table::data.table())
  }
  nd <- as.data.frame(pt_rows)
  cov_idx <- stats::setNames(
    seq_len(nrow(pt_rows)),
    as.character(pt_rows$covinteraction)
  )
  H <- matrix(0, nrow = nrow(pt_rows), ncol = length(valid))
  for (j in seq_along(valid)) {
    H[cov_idx[[valid[[j]]$a]], j] <- 1
    H[cov_idx[[valid[[j]]$b]], j] <- -1
  }
  hc <- marginaleffects::predictions(
    fit,
    newdata = nd,
    hypothesis = H,
    vcov = V
  )
  L <- t(H) %*% stats::predict(fit, newdata = nd, type = "lpmatrix")
  field <- function(f) vapply(valid, `[[`, character(1L), f)
  data.table::data.table(
    row = field("row"),
    prior = field("prior"),
    a = field("a"),
    b = field("b"),
    estimate = hc$estimate,
    se = sqrt(diag(L %*% V %*% t(L)))
  )
}

fit_one_contrast <- function(dd_imp, outcome_label = NA_character_, cfg = CFG) {
  res <- fit_waning_model(dd_imp, outcome_label, cfg)
  fit <- res$fit
  dd <- res$dd
  V <- stats::vcov(fit, sandwich = TRUE, freq = TRUE)
  rpc <- ref_preds_and_contrasts(fit, dd, V, cfg)
  om <- contrast_omnibus(fit, rpc$pt_rows, V, levels(dd$covinteraction), cfg)
  om$fit <- fit
  om$dd <- dd
  om$ids <- dd$id
  om$preds_t1 <- rpc$preds_t1
  om$contrasts <- rpc$contrasts
  om$waning <- contrast_waning(fit, dd, V, cfg)
  om[c(
    "fit",
    "dd",
    "ids",
    "preds_t1",
    "contrasts",
    "omnibus_byf5",
    "omnibus_increment",
    "omnibus_parts",
    "per_infection",
    "waning"
  )]
}

f5_omnibus_groups <- list(
  "0" = c("0->0", "0->1", "0->2"),
  "1" = c("1->1", "1->2", "1->3+")
)

wald_part <- function(Cmat, lab, Xp, beta, V) {
  Lc <- Cmat %*% Xp
  Vg <- Lc %*% V %*% t(Lc)
  dimnames(Vg) <- list(lab, lab)
  list(g = stats::setNames(as.numeric(Lc %*% beta), lab), V = Vg)
}

wald_stat <- function(pt) as.numeric(crossprod(pt$g, solve(pt$V, pt$g)))

contrast_omnibus <- function(fit, pt_rows, V, levs, cfg = CFG) {
  absent <- setdiff(
    union(unlist(f5_omnibus_groups), unlist(cfg$increment_pairs)),
    levs
  )
  need(
    length(absent) == 0L,
    sprintf(
      "fit_one_contrast: covinteraction level(s) %s have no rows, so the omnibus tests cannot be formed.",
      paste(absent, collapse = ", ")
    )
  )
  cov_pos <- stats::setNames(
    seq_len(nrow(pt_rows)),
    as.character(pt_rows$covinteraction)
  )
  Xp <- stats::predict(fit, newdata = as.data.frame(pt_rows), type = "lpmatrix")
  part <- function(Cmat, lab) wald_part(Cmat, lab, Xp, stats::coef(fit), V)
  byf5_parts <- lapply(f5_omnibus_groups, function(mem) {
    idx <- cov_pos[mem]
    Cp <- matrix(0, nrow = length(mem) - 1L, ncol = nrow(pt_rows))
    for (j in seq_len(length(mem) - 1L)) {
      Cp[j, idx[j]] <- 1
      Cp[j, idx[j + 1L]] <- -1
    }
    c(
      list(k = length(mem)),
      part(Cp, sprintf("%s - %s", mem[-length(mem)], mem[-1L]))
    )
  })
  omnibus_byf5 <- data.table::rbindlist(lapply(
    names(byf5_parts),
    function(g) {
      pt <- byf5_parts[[g]]
      W <- wald_stat(pt)
      data.table::data.table(
        f5 = g,
        k = pt$k,
        df = length(pt$g),
        stat = W,
        p = stats::pchisq(W, length(pt$g), lower.tail = FALSE)
      )
    }
  ))
  inc <- increment_omnibus(part, cov_pos, nrow(pt_rows), cfg)
  list(
    omnibus_byf5 = omnibus_byf5,
    omnibus_increment = inc$omnibus_increment,
    omnibus_parts = list(byf5 = byf5_parts, increment = inc$inc_part),
    per_infection = inc$per_infection
  )
}

increment_omnibus <- function(part, cov_pos, n_rows, cfg = CFG) {
  incs <- lapply(cfg$increment_pairs, function(pr) {
    v <- numeric(n_rows)
    v[cov_pos[pr[1L]]] <- 1
    v[cov_pos[pr[2L]]] <- -1
    v
  })
  Cinc <- do.call(
    rbind,
    lapply(seq_len(length(incs) - 1L), function(j) incs[[j]] - incs[[j + 1L]])
  )
  inc_lab <- vapply(cfg$increment_pairs, paste, character(1L), collapse = " - ")
  inc_part <- part(
    Cinc,
    sprintf("(%s) - (%s)", inc_lab[-length(inc_lab)], inc_lab[-1L])
  )
  W <- wald_stat(inc_part)
  five <- part(do.call(rbind, incs), inc_lab)
  gp <- gls_pool(five$g, five$V)
  list(
    omnibus_increment = data.table::data.table(
      df = length(inc_part$g),
      stat = W,
      p = stats::pchisq(W, length(inc_part$g), lower.tail = FALSE)
    ),
    inc_part = inc_part,
    per_infection = data.table::data.table(
      estimand = "per_infection",
      estimate = gp$estimate,
      se = gp$se
    )
  )
}

contrast_waning <- function(fit, dd, V, cfg = CFG) {
  t_seq <- seq(0, cfg$t_last_pred_cap, length.out = 50)
  nz_levs <- setdiff(levels(dd$covinteraction), "0->0")
  nz_levs <- nz_levs[nz_levs %in% as.character(dd$covinteraction)]
  waning <- data.table::rbindlist(lapply(nz_levs, function(cv) {
    data.table::rbindlist(lapply(t_seq, function(tv) {
      make_ref_row(dd, cv, tv, cfg)
    }))
  }))
  if (nrow(waning) == 0L) {
    return(data.table::data.table())
  }
  ref_row <- make_ref_row(dd, "0->0", 0, cfg)
  ref_fit <- as.numeric(stats::predict(fit, newdata = ref_row))
  pr_grid <- as.numeric(stats::predict(fit, newdata = waning))
  se_grid <- lpmatrix_excess_se(fit, waning, ref_row, V)
  waning[, fit := pr_grid]
  waning[, excess := pr_grid - ref_fit]
  waning[, excess_se := se_grid]
  waning
}

fit_one_contrast_cs <- function(
  dd_imp,
  outcome_label = NA_character_,
  cfg = CFG
) {
  res <- fit_one_contrast(cs_window_rows(dd_imp, cfg), outcome_label, cfg)
  res$cs_rows <- res$dd[, .(
    id,
    covinteraction = as.character(covinteraction),
    t_last
  )]
  res
}

cs_window_rows <- function(dd_imp, cfg = CFG) {
  win <- cfg$common_support
  dd <- dd_imp[covinteraction != "3+"]
  dd[covinteraction == "0->0" | (t_last >= win[1L] & t_last <= win[2L])]
}

fit_one_nof5_rows <- function(dd_imp, cfg = CFG) {
  prep_fit_dd(
    dd_imp[
      !(covinteraction %in% c("1->2", "1->3+", "2->3+") & is.na(t_f5_to_f6))
    ],
    cfg
  )
}

fit_one_nof5 <- function(dd_imp, cfg = CFG) {
  dd <- fit_one_nof5_rows(dd_imp, cfg)
  fit <- mgcv::gam(
    stats::as.formula(paste("y ~", cfg$model_rhs_nof5)),
    data = dd,
    method = "REML",
    select = cfg$gam_select
  )
  V <- stats::vcov(fit, sandwich = TRUE, freq = TRUE)
  list(
    fit = fit,
    dd = dd,
    contrasts_nof5 = ref_preds_and_contrasts(fit, dd, V, cfg)$contrasts
  )
}

fit_one_paf <- function(dd_imp, outcome_label = NA_character_, cfg = CFG) {
  nof5 <- fit_one_nof5(dd_imp$nof5, cfg)
  pn <- fit_paf_nc(dd_imp$paf, cfg)
  list(
    fit = nof5$fit,
    dd = nof5$dd,
    contrasts_nof5 = nof5$contrasts_nof5,
    paf_estimates = pn$estimates,
    paf_ids = pn$ids
  )
}

build_paf_dt <- function(dd, outcome, cfg = CFG) {
  d <- dd[dd$f4_count %in% "0"]
  d[, y_nc := as.numeric(get(sub("^f6_", "f4_", outcome)))]
  cv <- as.character(COV_TAXONOMY$covinteraction)
  f6 <- COV_TAXONOMY$f6_count[match(as.character(d$covinteraction), cv)]
  d[, f6_n := droplevels(factor(f6, levels = c("0", "1", "2", "3+")))]
  keep <- c("y", "y_nc", "f6_n", cfg$confounder_cols)
  d[stats::complete.cases(d[, ..keep])]
}

primary_paf_datasets <- function(arm_data, outcome, cfg = CFG) {
  src <- arm_data$bss_vax2p_mi
  f4 <- sub("^f6_", "f4_", outcome)
  keep_id <- src$id[!is.na(src[[f4]]) & !is.na(src[[outcome]])]
  lapply(arm_data$mice_primary$datasets, function(d) {
    build_paf_dt(build_analytic_dt(d[d$id %in% keep_id], outcome), outcome, cfg)
  })
}

fit_paf_nc <- function(dp, cfg = CFG) {
  frm <- stats::as.formula(paste("~", cfg$model_rhs_paf))
  X <- stats::model.matrix(frm, dp)
  dp0 <- data.table::copy(dp)
  dp0[, f6_n := factor("0", levels = levels(dp$f6_n))]
  dX <- X - stats::model.matrix(frm, dp0)
  n <- nrow(X)
  p <- ncol(X)
  qx <- qr(X)
  need(
    qx$rank >= p,
    sprintf(
      "fit_paf_nc: the design matrix has rank %d and %d columns.",
      qx$rank,
      p
    )
  )
  Y <- cbind(main = as.numeric(dp$y), nc = as.numeric(dp$y_nc))
  beta <- qr.coef(qx, Y)
  pc <- list(
    E = Y - X %*% beta,
    B = X %*% chol2inv(qr.R(qx)),
    scale_coef = sqrt(n / (n - p)),
    cell = interaction(dp$c_age, dp$gen_gender, drop = TRUE),
    X = X,
    dX = dX,
    G_prev = X %*% beta,
    G_ap = dX %*% beta
  )
  key_pop <- paste(cfg$norway_pop_full$c_age, cfg$norway_pop_full$gen_gender)
  pop_cell <- cfg$norway_pop_full$pop_cell[
    match(paste(dp$c_age, dp$gen_gender), key_pop)
  ]
  pc$w <- pop_cell / stats::ave(numeric(n) + 1, pc$cell, FUN = sum)
  band <- as.character(dp$c_age_paf)
  strata <- c("Overall", levels(cfg$norway_pop_paf$c_age_paf))
  estimates <- data.table::rbindlist(lapply(strata, function(s) {
    in_s <- if (s == "Overall") rep(TRUE, n) else band %in% s
    paf_stratum(pc, s, in_s, cfg)
  }))
  list(estimates = estimates, ids = dp$id)
}

paf_stratum <- function(pc, s, in_s, cfg = CFG) {
  pop_s <- sum(pc$w[in_s])
  ws <- data.table::fifelse(in_s, pc$w / pop_s, 0)
  part <- function(G, D) {
    h <- drop(pc$B %*% colSums(ws * D))
    inf <- pc$scale_coef *
      h *
      pc$E +
      ws * (G - apply(G, 2L, function(g) stats::ave(g, pc$cell)))
    list(est = colSums(ws * G), inf = inf)
  }
  qty <- function(est, inf) list(est = est, inf = inf)
  ratio_q <- function(num, den) {
    r <- num$est / den$est
    qty(r, (num$inf - r * den$inf) / den$est)
  }
  pv <- part(pc$G_prev, pc$X)
  ap <- part(pc$G_ap, pc$dX)
  q <- list(
    prev_main = qty(pv$est[[1L]], pv$inf[, 1L]),
    ap_main = qty(ap$est[[1L]], ap$inf[, 1L]),
    prev_nc = qty(pv$est[[2L]], pv$inf[, 2L]),
    ap_nc = qty(ap$est[[2L]], ap$inf[, 2L])
  )
  q$ap_diff <- qty(q$ap_main$est - q$ap_nc$est, q$ap_main$inf - q$ap_nc$inf)
  q$paf_main <- ratio_q(q$ap_main, q$prev_main)
  q$paf_nc <- ratio_q(q$ap_nc, q$prev_nc)
  q$paf_diff <- ratio_q(q$ap_diff, q$prev_main)
  q <- q[cfg$paf_quantities]
  data.table::data.table(
    stratum = s,
    quantity = names(q),
    n = sum(in_s),
    pop_n = pop_s,
    est = unname(vapply(q, `[[`, numeric(1L), "est")),
    var = unname(vapply(q, function(x) sum(x$inf^2), numeric(1L)))
  )
}

add_t_interval <- function(dt, est_col) {
  dt[, lwr := get(est_col) - stats::qt(0.975, df) * se]
  dt[, upr := get(est_col) + stats::qt(0.975, df) * se]
  dt
}

pool_slot <- function(iters, slot, est_col, keys) {
  if (is.null(iters[[1L]][[slot]])) {
    return(NULL)
  }
  pooled <- rubin_pool_dt(lapply(iters, `[[`, slot), est_col, "se", keys)
  add_t_interval(pooled, est_col)
}

pool_waning <- function(iters) {
  if (is.null(iters[[1L]]$waning)) {
    return(NULL)
  }
  w <- data.table::copy(iters[[1L]]$waning)
  if (nrow(w) == 0L) {
    return(w)
  }
  pooled <- rubin_pool_dt(
    lapply(iters, `[[`, "waning"),
    "excess",
    "excess_se",
    c("covinteraction", "t_last")
  )
  w[
    pooled,
    on = c("covinteraction", "t_last"),
    `:=`(excess = i.excess, excess_se = i.excess_se, excess_df = i.df)
  ]
  w[, excess_lwr := excess - stats::qt(0.975, excess_df) * excess_se]
  w[, excess_upr := excess + stats::qt(0.975, excess_df) * excess_se]
  w
}

pool_paf <- function(iters) {
  est_list <- Filter(Negate(is.null), lapply(iters, `[[`, "paf_estimates"))
  if (length(est_list) == 0L) {
    return(NULL)
  }
  data.table::rbindlist(est_list)[,
    {
      rc <- rubin_ci(est, var)
      list(
        n = mean(n),
        pop_n = mean(pop_n),
        est = rc$est,
        se = rc$se,
        df = rc$df,
        fmi = rc$fmi,
        lwr = rc$lwr,
        upr = rc$upr
      )
    },
    by = .(stratum, quantity)
  ]
}

om_present <- function(iters, slot, arm, outcome_label) {
  got <- vapply(iters, function(it) !is.null(it[[slot]]), logical(1L))
  need(
    !any(got) || all(got),
    sprintf(
      "pool_fits: arm %s, outcome %s: imputation(s) %s lack the %s test that imputation(s) %s have.",
      arm,
      outcome_label,
      paste(which(!got), collapse = ", "),
      slot,
      paste(which(got), collapse = ", ")
    )
  )
  all(got)
}

pool_omnibus_byf5 <- function(iters, arm, outcome_label) {
  if (!om_present(iters, "omnibus_byf5", arm, outcome_label)) {
    return(NULL)
  }
  if (length(iters) == 1L) {
    return(iters[[1L]]$omnibus_byf5)
  }
  parts <- lapply(iters, function(it) it$omnibus_parts$byf5)
  groups <- names(parts[[1L]])
  need(
    all(vapply(parts, function(x) identical(names(x), groups), logical(1L))),
    sprintf(
      "pool_fits: arm %s, outcome %s: the imputations differ in their F5-origin omnibus groups.",
      arm,
      outcome_label
    )
  )
  data.table::rbindlist(lapply(groups, function(g) {
    d1 <- d1_pool(
      lapply(parts, function(x) x[[g]]$g),
      lapply(parts, function(x) x[[g]]$V)
    )
    data.table::data.table(
      f5 = g,
      k = parts[[1L]][[g]]$k,
      df = d1$df1,
      stat = d1$stat,
      p = d1$p,
      df_denom = d1$df2
    )
  }))
}

pool_omnibus_increment <- function(iters, arm, outcome_label) {
  if (!om_present(iters, "omnibus_increment", arm, outcome_label)) {
    return(NULL)
  }
  if (length(iters) == 1L) {
    return(iters[[1L]]$omnibus_increment)
  }
  parts <- lapply(iters, function(it) it$omnibus_parts$increment)
  need(
    !any(vapply(parts, is.null, logical(1L))),
    sprintf(
      "pool_fits: arm %s, outcome %s: an imputation has no increment omnibus parts.",
      arm,
      outcome_label
    )
  )
  d1 <- d1_pool(lapply(parts, `[[`, "g"), lapply(parts, `[[`, "V"))
  data.table::data.table(
    df = d1$df1,
    stat = d1$stat,
    p = d1$p,
    df_denom = d1$df2
  )
}

pool_per_infection <- function(iters, omnibus_increment) {
  pin <- pool_slot(iters, "per_infection", "estimate", "estimand")
  if (is.null(pin)) {
    return(NULL)
  }
  pin[, p := 2 * stats::pt(abs(estimate / se), df, lower.tail = FALSE)]
  pin[, p_equal := omnibus_increment$p]
  pin
}

pool_fits <- function(iters, arm, outcome_label, cfg = CFG) {
  m <- length(iters)
  need(
    m > 0L,
    sprintf("pool_fits: arm %s, outcome %s: no fit.", arm, outcome_label)
  )
  contrast_keys <- c("row", "prior", "a", "b")
  omnibus_increment <- pool_omnibus_increment(iters, arm, outcome_label)
  retval <- list(
    fit = iters[[1L]]$fit,
    dd = iters[[1L]]$dd,
    arm = arm,
    outcome = outcome_label,
    preds_t1 = pool_slot(
      iters,
      "preds_t1",
      "pred",
      c("covinteraction", "t_last")
    ),
    contrasts = pool_slot(iters, "contrasts", "estimate", contrast_keys),
    contrasts_nof5 = pool_slot(
      iters,
      "contrasts_nof5",
      "estimate",
      contrast_keys
    ),
    omnibus_byf5 = pool_omnibus_byf5(iters, arm, outcome_label),
    omnibus_increment = omnibus_increment,
    per_infection = pool_per_infection(iters, omnibus_increment),
    waning = pool_waning(iters),
    ids_by_imp = if (is.null(iters[[1L]]$paf_ids)) {
      NULL
    } else {
      lapply(iters, `[[`, "paf_ids")
    },
    paf_pooled = pool_paf(iters),
    note = if (m == 1L) {
      NA_character_
    } else {
      sprintf("MI m=%d (Rubin-pooled; per-subject cells averaged over m)", m)
    }
  )
  if (!is.null(iters[[1L]]$cs_rows)) {
    retval$cs_rows <- lapply(iters, `[[`, "cs_rows")
  }
  retval
}

build_prex_dt <- function(cohort_dt, outcome) {
  d <- data.table::copy(cohort_dt)
  d[, y_post := as.numeric(get(outcome))]
  d[, y_pre := as.numeric(get(sub("^f6_", "f5_", outcome)))]
  d[, lag_post := y_pre]
  d[, lag_pre := as.numeric(get(sub("^f6_", "f4_", outcome)))]
  d[!is.na(y_pre) & !is.na(y_post)]
}

primary_analysis_datasets <- function(arm_data, outcome) {
  keep_id <- build_prex_dt(arm_data$bss_vax2p_mi, outcome)$id
  lapply(arm_data$mice_primary$datasets, function(d) {
    build_prex_dt(build_analytic_dt(d[d$id %in% keep_id], outcome), outcome)
  })
}

prex_specs <- function(cfg = CFG) {
  pre <- paste("y_pre ~", cfg$prex_rhs_pre)
  post <- paste("y_post ~", cfg$prex_rhs_post)
  list(
    base = list(pre = pre, post = post, drop = NULL),
    no_early = list(pre = pre, post = post, drop = "early"),
    other_sym = list(
      pre = paste(pre, "+ oth_f4"),
      post = paste(post, "+ oth_f5"),
      drop = NULL
    ),
    no_recent_f5 = list(pre = pre, post = post, drop = "recent_f5")
  )
}

prex_cc_data <- function(cohort_dt, outcome, spec) {
  dd <- build_prex_dt(cohort_dt, outcome)
  if (!is.null(spec$drop)) {
    dd <- dd[get(spec$drop) == FALSE]
  }
  vars <- unique(c(
    all.vars(stats::as.formula(spec$pre)),
    all.vars(stats::as.formula(spec$post))
  ))
  dd[stats::complete.cases(dd[, ..vars])]
}

prex_vcov <- function(f1, f2, L2, n) {
  B1 <- f1$Vp / f1$sig2
  B2 <- f2$Vp / f2$sig2
  U1 <- stats::predict(f1, type = "lpmatrix") *
    stats::residuals(f1, type = "response")
  U2 <- stats::predict(f2, type = "lpmatrix") *
    stats::residuals(f2, type = "response")
  V22 <- B2 %*% crossprod(U2) %*% B2
  w <- gls_pool(as.numeric(L2 %*% stats::coef(f2)), L2 %*% V22 %*% t(L2))$w
  c1 <- n / (n - sum(f1$edf))
  c2 <- n / (n - sum(f2$edf))
  list(
    V11 = c1 * (B1 %*% crossprod(U1) %*% B1),
    V22 = c2 * V22,
    V12 = sqrt(c1 * c2) * (B1 %*% crossprod(U1, U2) %*% B2),
    w = w
  )
}

prex_increment_rows <- function(f1, f2, dd, cfg = CFG) {
  levs <- levels(dd$covinteraction)
  nd <- dd[rep(1L, length(levs))]
  nd[, covinteraction := factor(levs, levels = levs)]
  nd[, any_infection_f5 := as.numeric(!startsWith(levs, "0"))]
  nd[, t_last_f5 := any_infection_f5]
  nd[, any_infection := as.numeric(levs != "0->0")]
  nd[, t_last := any_infection * cfg$traj_eval_years]
  X1 <- stats::predict(f1, newdata = nd, type = "lpmatrix")
  X2 <- stats::predict(f2, newdata = nd, type = "lpmatrix")
  rownames(X1) <- rownames(X2) <- levs
  rows <- function(X) {
    do.call(
      rbind,
      lapply(cfg$increment_pairs, function(pr) X[pr[1L], ] - X[pr[2L], ])
    )
  }
  list(L1 = rows(X1), L2 = rows(X2))
}

fit_prex_pair <- function(dd, frm_pre, frm_post, cfg = CFG) {
  frm_pre <- stats::as.formula(frm_pre)
  frm_post <- stats::as.formula(frm_post)
  vars <- unique(c(all.vars(frm_pre), all.vars(frm_post)))
  dd <- dd[stats::complete.cases(dd[, ..vars])]
  dd[, covinteraction := droplevels(covinteraction)]
  f1 <- mgcv::gam(frm_pre, data = dd, method = "REML", select = TRUE)
  f2 <- mgcv::gam(frm_post, data = dd, method = "REML", select = TRUE)
  L <- prex_increment_rows(f1, f2, dd, cfg)
  vc <- prex_vcov(f1, f2, L$L2, nrow(dd))
  x <- list(
    main = as.numeric(L$L2 %*% stats::coef(f2)),
    d = as.numeric(L$L1 %*% stats::coef(f1))
  )
  x$bound <- x$main - x$d
  C12 <- L$L1 %*% vc$V12 %*% t(L$L2)
  C <- list(
    main = L$L2 %*% vc$V22 %*% t(L$L2),
    d = L$L1 %*% vc$V11 %*% t(L$L1)
  )
  C$bound <- C$main + C$d - C12 - t(C12)
  pin <- vapply(x, function(v) sum(vc$w * v), numeric(1L))
  pin[["bound"]] <- pin[["main"]] - pin[["d"]]
  list(
    increments = prex_increment_table(x, C, cfg),
    per_infection = data.table::data.table(
      measure = names(x),
      estimate = unname(pin),
      se = vapply(
        C,
        function(Ck) sqrt(as.numeric(t(vc$w) %*% Ck %*% vc$w)),
        numeric(1L)
      )
    ),
    equality = prex_equality(x, C, cfg),
    n = nrow(dd),
    ids = dd$id,
    vcov = vc[c("V11", "V22", "V12")]
  )
}

prex_increment_labels <- function(cfg = CFG) {
  vapply(cfg$increment_pairs, paste, character(1L), collapse = " vs ")
}

prex_increment_table <- function(x, C, cfg = CFG) {
  inc <- prex_increment_labels(cfg)
  data.table::data.table(
    measure = rep(names(x), each = length(inc)),
    increment = rep(inc, length(x)),
    estimate = unlist(x, use.names = FALSE),
    se = unlist(lapply(C, function(Ck) sqrt(diag(Ck))), use.names = FALSE)
  )
}

prex_equality <- function(x, C, cfg = CFG) {
  inc <- prex_increment_labels(cfg)
  D <- cbind(diag(4L), 0) - cbind(0, diag(4L))
  lab <- sprintf("(%s) - (%s)", inc[-5L], inc[-1L])
  lapply(stats::setNames(nm = names(x)), function(k) {
    V <- D %*% C[[k]] %*% t(D)
    dimnames(V) <- list(lab, lab)
    list(g = stats::setNames(as.numeric(D %*% x[[k]]), lab), V = V)
  })
}

prex_equality_test <- function(parts, k) {
  if (length(parts) == 1L) {
    g <- parts[[1L]]$g
    W <- as.numeric(crossprod(g, solve(parts[[1L]]$V, g)))
    return(data.table::data.table(
      measure = k,
      stat = W,
      df = length(g),
      p = stats::pchisq(W, length(g), lower.tail = FALSE),
      df_denom = NA_real_
    ))
  }
  d1 <- d1_pool(lapply(parts, `[[`, "g"), lapply(parts, `[[`, "V"))
  data.table::data.table(
    measure = k,
    stat = d1$stat,
    df = d1$df1,
    p = d1$p,
    df_denom = d1$df2
  )
}

pool_prex <- function(iters) {
  ci <- function(dt) {
    dt[, lwr := estimate - stats::qt(0.975, df) * se]
    dt[, upr := estimate + stats::qt(0.975, df) * se]
    dt[, p := 2 * stats::pt(abs(estimate / se), df, lower.tail = FALSE)]
    dt[, fmi := NULL]
    dt[]
  }
  equality <- data.table::rbindlist(lapply(
    names(iters[[1L]]$equality),
    function(k) {
      prex_equality_test(lapply(iters, function(it) it$equality[[k]]), k)
    }
  ))
  list(
    increments = ci(rubin_pool_dt(
      lapply(iters, `[[`, "increments"),
      "estimate",
      "se",
      c("measure", "increment")
    )),
    per_infection = ci(rubin_pool_dt(
      lapply(iters, `[[`, "per_infection"),
      "estimate",
      "se",
      "measure"
    )),
    equality = equality,
    n = iters[[1L]]$n
  )
}

v69_fit_results <- function(res) {
  key <- function(r) sprintf("fit__%s__%s", r$arm, r$outcome)
  by_key <- function(kind) {
    stats::setNames(res[[kind]], vapply(res[[kind]], key, character(1L)))
  }
  ct <- by_key("contrast")
  pf <- by_key("paf")
  rows <- if (is.null(res$fit_rows)) list() else by_key("fit_rows")
  cs <- stats::setNames(
    res$common_support,
    sprintf(
      "fit__bss_vax2p_mi__%s",
      vapply(res$common_support, `[[`, character(1L), "outcome")
    )
  )
  keys <- union(names(ct), names(pf))
  out <- lapply(stats::setNames(nm = keys), function(k) {
    merge_fit_result(ct[[k]], pf[[k]], rows[[k]], cs[[k]])
  })
  out
}

merge_fit_result <- function(cr, pr, rows, cs) {
  base <- if (is.null(cr)) pr else cr
  out <- list(
    dd = rows$dd,
    arm = base$arm,
    outcome = base$outcome,
    preds_t1 = cr$preds_t1,
    contrasts = cr$contrasts,
    contrasts_nof5 = pr$contrasts_nof5,
    omnibus_byf5 = cr$omnibus_byf5,
    omnibus_increment = cr$omnibus_increment,
    per_infection = cr$per_infection,
    waning = cr$waning,
    ids_by_imp = rows$ids_by_imp,
    paf_pooled = pr$paf_pooled,
    note = base$note
  )
  if (!is.null(cs)) {
    out$common_support <- c(
      list(dd = rows$common_support$dd),
      cs,
      list(ids_by_imp = NULL, cs_rows = rows$common_support$cs_rows)
    )
  }
  out
}

v69_prex_fits <- function(res) {
  vals <- c(unname(res$prex), unname(res$prex_emq))
  keys <- vapply(
    vals,
    function(r) sprintf("prex__%s__%s__%s", r$arm, r$spec, r$outcome),
    character(1L)
  )
  stats::setNames(
    lapply(vals, function(r) r[setdiff(names(r), c("arm", "spec", "outcome"))]),
    keys
  )
}

fit_summary <- function(fit_results) {
  data.table::rbindlist(lapply(names(fit_results), function(key) {
    r <- fit_results[[key]]
    e <- r$paf_pooled[stratum == "Overall"]
    pct <- function(q) round(100 * e$est[match(q, e$quantity)], 1)
    data.table::data.table(
      arm = r$arm,
      outcome = .outcome_label(r$outcome),
      n = e$n[1L],
      paf_main = pct("paf_main"),
      paf_nc = pct("paf_nc"),
      paf_diff = pct("paf_diff")
    )
  }))
}

max_fmi <- function(fit_results) {
  mi_keys <- grep("^fit__bss_vax2p_mi__", names(fit_results), value = TRUE)
  fv <- unlist(lapply(mi_keys, function(k) {
    c(fit_results[[k]]$contrasts$fmi, fit_results[[k]]$paf_pooled$fmi)
  }))
  if (length(fv)) max(fv, na.rm = TRUE) else NA_real_
}

fit_f5_stratified <- function(dd_analytic, outcome_label, cfg = CFG) {
  dd <- add_cov_taxonomy(dd_analytic)
  dd$covinteraction <- droplevels(dd$covinteraction)
  keep_vars <- c(
    "y",
    "covinteraction",
    "f5_outcome",
    "c_age",
    "deriv_education",
    "deriv_hh_income",
    "gen_gender",
    "deriv_chron_sum",
    "f6_cal_year",
    "t_last",
    "any_infection",
    "is_count1",
    "is_count2",
    "is_count3plus"
  )
  dd <- dd[complete.cases(dd[, ..keep_vars])]

  frm0 <- as.formula(paste("y ~", cfg$model_rhs_contrasts))
  frm1 <- as.formula(paste("y ~", cfg$model_rhs_count_by))
  fit_m0 <- mgcv::gam(frm0, data = dd, method = "REML", select = cfg$gam_select)
  fit_m1 <- mgcv::gam(frm1, data = dd, method = "REML", select = cfg$gam_select)

  fits_strat <- list()
  for (s in c("0", "1", "2")) {
    sub <- dd[f5_count == s]
    if (nrow(sub) < 100L) {
      fits_strat[[s]] <- NULL
      next
    }
    sub <- copy(sub)
    sub$covinteraction <- droplevels(sub$covinteraction)
    fit <- mgcv::gam(frm0, data = sub, method = "REML", select = cfg$gam_select)
    fits_strat[[s]] <- list(fit = fit, dd = sub)
  }

  list(
    dd_pooled = dd,
    fit_m0 = fit_m0,
    fit_m1 = fit_m1,
    fits_strat = fits_strat
  )
}

waning_assumption_data <- function(dd_a, cfg = CFG) {
  panel_specs <- list(
    list(key = "0", label = "F5 = 0 infections", trajs = c("0->1", "0->2")),
    list(key = "1", label = "F5 = 1 infection", trajs = c("1->2", "1->3+")),
    list(key = "2", label = "F5 = 2 infections", trajs = c("2->3+"))
  )
  fits <- fit_f5_stratified(dd_a, NA_character_, cfg)
  plot_dt <- data.table::rbindlist(lapply(panel_specs, function(ps) {
    trajs <- intersect(ps$trajs, levels(fits$dd_pooled$covinteraction))
    data.table::rbindlist(lapply(trajs, function(cv) {
      waning_assumption_curves(fits, ps, cv, cfg)
    }))
  }))
  models <- unname(cfg$figure_labels$model[c("primary", "count", "f5")])
  plot_dt[, .(
    panel = as.character(factor(
      panel,
      levels = vapply(panel_specs, `[[`, character(1L), "label")
    )),
    covinteraction = cv,
    count = as.character(factor(count, levels = c("1", "2", "3+"))),
    t_last,
    pred,
    model = as.character(factor(model, levels = models))
  )]
}

waning_assumption_curves <- function(fits, ps, cv, cfg = CFG) {
  t_grid <- seq(0, cfg$t_last_pred_cap, length.out = 50)
  cnt <- as.character(COV_TAXONOMY$f6_count)[
    match(cv, as.character(COV_TAXONOMY$covinteraction))
  ]
  grid <- function(dd) {
    g <- data.table::rbindlist(lapply(t_grid, function(tv) {
      make_ref_row(dd, cv, tv, cfg)
    }))
    g[, is_count1 := as.numeric(cnt == "1")]
    g[, is_count2 := as.numeric(cnt == "2")]
    g[, is_count3plus := as.numeric(cnt == "3+")]
    g
  }
  curve <- function(fit, g, model) {
    data.table::data.table(
      panel = ps$label,
      cv = cv,
      count = cnt,
      t_last = t_grid,
      pred = pmax(0, as.numeric(stats::predict(fit, newdata = g))),
      model = cfg$figure_labels$model[[model]]
    )
  }
  g_pool <- grid(fits$dd_pooled)
  out <- list(
    curve(fits$fit_m0, g_pool, "primary"),
    curve(fits$fit_m1, g_pool, "count")
  )
  strat <- fits$fits_strat[[ps$key]]
  if (!is.null(strat) && cv %in% levels(strat$dd$covinteraction)) {
    out[[3L]] <- curve(strat$fit, grid(strat$dd), "f5")
  }
  data.table::rbindlist(out)
}

fmt_ci <- function(e, l, u) sprintf("%.1f (%.1f to %.1f)", e, l, u)

fmt_pvals <- function(p) vapply(p, .fmt_pval, character(1L), USE.NAMES = FALSE)

fmt_fdr <- function(fdr) ifelse(fdr < 0.001, "<0.001", sprintf("%.3f", fdr))

fmt_pp_ci <- function(e, l, u) {
  sprintf(
    "%.1f (%s)",
    100 * e,
    .nature_interval(sprintf("%.1f", 100 * l), sprintf("%.1f", 100 * u))
  )
}

fmt_as_is <- function(x) x

fmt_title <- function(var) {
  c(
    c_age = "Age group, years",
    gen_gender = "Sex",
    deriv_education = "Education",
    deriv_hh_income = "Household income (NOK)",
    deriv_chron_sum = "Number of chronic conditions",
    f4_vax = "Vaccination status",
    f5_c19_pos_reason_last = "Reasons to believe had COVID-19 (last time)*"
  )[[var]]
}

fmt_note <- function(key, n, base) {
  pct_note <- "Percentages are of the participants with data on that characteristic in that column; Missing gives the number without data."
  text <- c(
    t1_data = "Data are n (%) or mean (SD).",
    t1_pct = pct_note,
    t1_symptoms = "Symptoms at F6: one or more of fatigue, memory problems or concentration problems in the past 3 weeks, reported at F6.",
    t1_missing = "Overall includes %s participants with missing symptom status at F6.",
    t1_reason = "*Self-reported at F5, and asked only of participants who reported a previous SARS-CoV-2 infection; a response of not applicable counts as missing.",
    t1_confirmed = "The confirmed-infection sensitivity cohort requires a positive PCR or antigen test for the most recent infection reported at F5 and at F6.",
    e1_data = "Data are n (%).",
    e1_base = "Base: the root cohort, every participant in the source file aged 18 years or older with recorded sex and no recorded COVID-19 hospitalisation (n=%s). Included: the primary analysis cohort (n=%s). Excluded: the eligible participants (the root cohort) who are not in the primary analysis cohort (n=%s). Included + Excluded = %s.",
    e1_pct = pct_note,
    e1_norway = "Norway: adults aged 18 years or older on Jan 1, 2026, Statistics Norway table 07459 (07459_20260415-150448.xlsx), for N, age and sex. Education: adults aged 20 years or older in 2025, Statistics Norway table 08921, with tertiary vocational education counted as upper secondary and unknown or no completed education as Missing. The other rows show n/a.",
    t2_1 = "Rows: the F4 responders with no infection at F4 and an observed F4 and F6 outcome, in the primary cohort. Each outcome has its own rows.",
    t2_2 = "Two linear probability models on the same rows: the main model fits the F6 outcome, and the negative control model fits the F4 outcome.",
    t2_3 = "The exposure of both is the number of infections at F6 (0, 1, 2, 3+). Both adjust for age group, sex, education, household income, number of chronic diseases and calendar year of F6.",
    t2_4 = "An infection after F4 cannot cause an F4 symptom, so the negative control estimates the bias of the main estimate.",
    t2_5 = "Age-sex standardized to the Norwegian adult population of 1 January 2026 (Statistics Norway table 07459, %s adults).",
    t2_6 = "The attributable fraction of the difference is the difference in attributable share divided by the main prevalence.",
    e2_1 = "All ages. In each column, the rows are the F4 responders with no infection at F4 and an observed F4 and F6 outcome, in that cohort.",
    e2_2 = "The two models and the standardization are those of Table 2.",
    e2_3 = "F4 reference: the complete-case cohort with the F6 outcome of the never-infected participants replaced by their F4 outcome.",
    e2a_1 = "Primary cohort. Each age group is age-sex standardized to its own Norwegian population.",
    e2a_2 = "The age-group attributable fractions of the cognitive outcomes, memory and concentration, are unstable.",
    s6_1 = "Primary analysis cohort, observed values at F6 before imputation, as in Table 1.",
    s6_2 = "Yes: the symptom reported at F6 for the past 3 weeks. No: the symptom not reported.",
    s6_3 = "Data are mean (SD). P is from a Welch two-sample t-test (unequal variances) of Yes against No.",
    s6_4 = "Each cell uses the participants with that row's score and that symptom observed.",
    s6_5 = "Item scores run from 0 to 4. The sum score runs from 0 to 52 and is observed only when all 13 items are observed."
  )[[key]]
  switch(
    key,
    t1_missing = sprintf(text, .nature_int(n)),
    e1_base = sprintf(
      text,
      .nature_int(n + base),
      .nature_int(n),
      .nature_int(base),
      .nature_int(n + base)
    ),
    t2_5 = sprintf(text, .nature_int(.paf_pop_total(CFG))),
    text
  )
}

fmt_number_cell <- function(r) {
  switch(
    r$kind,
    int = .nature_int(r$n),
    n_pct = .nature_n_pct(r$n, r$base),
    mean_sd = if (r$n == 0) "n/a" else sprintf("%.1f (%.1f)", r$est, r$sd),
    mean_sd_raw = sprintf("%.1f (%.1f)", r$est, r$sd),
    pval_blank = if (is.na(r$p)) "" else .fmt_pval(r$p),
    paf = .fmt_paf_pct(r$est, r$lwr, r$upr),
    ap = .fmt_paf_rate(r$est, r$lwr, r$upr),
    paf_n = .fmt_paf_n(r$est, r$lwr, r$upr, r$base),
    stop("fmt_cells: the kind ", r$kind, " is unknown.", call. = FALSE)
  )
}

fmt_cell <- function(r) {
  switch(
    r$kind,
    label = r$text,
    empty = "",
    na_text = "n/a",
    title = fmt_title(r$text),
    paf_block = CFG$figure_labels$paf_block[[r$text]],
    stratum = .paf_stratum_label(r$text, CFG),
    note = fmt_note(r$text, r$n, r$base),
    note_s6_range = sprintf(
      "%s, n per group over the 14 rows: No %s, Yes %s.",
      r$text,
      paste(.nature_int(c(r$n, r$base)), collapse = " to "),
      paste(.nature_int(c(r$lwr, r$upr)), collapse = " to ")
    ),
    fmt_number_cell(r)
  )
}

fmt_cells <- function(x) {
  x <- as.data.frame(x)
  value <- vapply(seq_len(nrow(x)), function(i) fmt_cell(x[i, ]), character(1L))
  rows <- unique(x$row)
  cols <- unique(x$col)
  m <- matrix(NA_character_, length(rows), length(cols))
  m[cbind(match(x$row, rows), match(x$col, cols))] <- value
  out <- as.data.frame(m, stringsAsFactors = FALSE)
  names(out) <- cols
  data.table::as.data.table(out)
}

fmt_supp_table_6 <- function(x) {
  out <- as.data.frame(fmt_cells(x))
  out[is.na(out)] <- ""
  data.table::as.data.table(out)
}

fmt_results_para_1 <- function(x) {
  x <- as.data.frame(x)
  one <- function(r) {
    switch(
      r$item,
      enrolled = c(
        sprintf(
          "Enrolled (B_Form_created) in %s, %% of the whole cohort (n = %d)",
          r$year,
          r$total
        ),
        sprintf("%.1f", 100 * r$n / r$total)
      ),
      age = c(
        sprintf("Age, years, mean (range), primary cohort (n = %d)", r$n),
        sprintf("%.0f (%d-%d)", r$est, r$lo, r$hi)
      ),
      f5_f6_days = c(
        "Days from F5 to F6 response, median (10th-90th percentile), primary cohort",
        sprintf("%.0f (%.0f-%.0f)", r$est, r$lo, r$hi)
      ),
      response_date = c(
        paste("Median response date", r$wave),
        as.character(r$date)
      ),
      tlast = c(
        "Years from latest infection to F6, median (10th-90th percentile)",
        sprintf("%.2f (%.2f-%.2f)", r$est, r$lo, r$hi)
      )
    )
  }
  cells <- vapply(seq_len(nrow(x)), function(i) one(x[i, ]), character(2L))
  data.table::data.table(item = cells[1L, ], value = cells[2L, ])
}

fmt_exposure <- function(x) {
  data.table::dcast(
    data.table::as.data.table(x),
    wave ~ count,
    value.var = "share_pct",
    fun.aggregate = function(v) sprintf("%.1f", v)
  )
}

fmt_prevalence <- function(x) {
  d <- data.table::as.data.table(x)
  d$v <- fmt_ci(d$est, d$lwr, d$upr)
  data.table::dcast(d, outcome + group ~ wave, value.var = "v")
}

fmt_contrasts_by_arm <- function(x) {
  d <- data.table::as.data.table(x)
  d$v <- fmt_ci(100 * d$estimate, 100 * d$lwr, 100 * d$upr)
  d$contrast <- paste(d$a, "vs", d$b)
  d <- data.table::dcast(d, outcome + contrast ~ arm, value.var = "v")
  data.table::setcolorder(d, c("outcome", "contrast", names(CFG$arms)))
}

fmt_prex_pooled <- function(x) {
  lab <- CFG$figure_labels$prex_measure
  d <- data.table::data.table(
    outcome = x$outcome,
    cohort = x$cohort,
    specification = x$specification,
    n = .nature_int(x$n),
    main = fmt_ci(100 * x$main_est, 100 * x$main_lwr, 100 * x$main_upr),
    d = fmt_ci(100 * x$d_est, 100 * x$d_lwr, 100 * x$d_upr),
    bound = fmt_ci(100 * x$bound_est, 100 * x$bound_lwr, 100 * x$bound_upr),
    P_bound = fmt_pvals(x$p_bound),
    P_heterogeneity_bound = fmt_pvals(x$bound_het)
  )
  data.table::setnames(
    d,
    c("main", "d", "bound"),
    unname(lab[c("main", "d", "bound")])
  )
}

fmt_supp_table_4 <- function(x) {
  pooled <- x$increment == "Pooled per infection"
  het <- function(p) ifelse(pooled, fmt_pvals(p), "")
  d <- data.table::data.table(
    Cohort = x$cohort,
    Specification = x$specification,
    Outcome = x$outcome,
    Increment = x$increment,
    `Main estimate (pp, 95% CI)` = fmt_pp_ci(
      x$main_est,
      x$main_lwr,
      x$main_upr
    ),
    d = fmt_pp_ci(x$d_est, x$d_lwr, x$d_upr),
    bound = fmt_pp_ci(x$bound_est, x$bound_lwr, x$bound_upr),
    `P (bound)` = fmt_pvals(x$p_bound),
    `P for heterogeneity (main)` = het(x$main_het),
    `P for heterogeneity (negative control)` = het(x$d_het),
    `P for heterogeneity (bound)` = het(x$bound_het)
  )
  data.table::setnames(
    d,
    c("d", "bound"),
    paste(CFG$figure_labels$prex_measure[c("d", "bound")], "(pp, 95% CI)")
  )
}

fmt_figure_4 <- function(x) {
  d <- data.table::data.table(
    cutoff = x$cutoff,
    item = sprintf("Q%d  %s", x$item, x$item_label),
    bound = fmt_ci(x$estimate_pp, x$lwr_pp, x$upr_pp),
    FDR = fmt_fdr(x$fdr),
    heterogeneous = x$heterogeneous
  )
  data.table::setnames(d, "bound", CFG$figure_labels$prex_measure[["bound"]])
}

fmt_p_values <- function(x) {
  cols <- CFG$figure_labels$fig3_column[x$measure]
  data.table::data.table(
    figure = "Figure_3",
    panel = substr(unname(cols), 1L, 1L),
    outcome = x$outcome,
    facet = gsub("\n", " ", unname(cols), fixed = TRUE),
    P_printed = ifelse(
      x$p < 0.001,
      "Heterogeneity, P < 0.001",
      sprintf("Heterogeneity, P = %.3f", x$p)
    )
  )
}

fmt_tlast <- function(x) {
  data.table::data.table(
    trajectory = x$trajectory,
    n = .nature_int(x$n),
    `median (10th-90th percentile)` = sprintf(
      "%.2f (%.2f-%.2f)",
      x$median,
      x$q10,
      x$q90
    )
  )
}

fmt_reference_profile <- function(x) {
  d <- data.table::as.data.table(x)
  d$v <- fmt_ci(100 * d$pred, 100 * d$lwr, 100 * d$upr)
  data.table::dcast(d, covinteraction ~ outcome, value.var = "v")
}

fmt_f5_adjustment <- function(x) {
  data.table::data.table(
    outcome = x$outcome,
    contrast = paste(x$a, "vs", x$b),
    adjusted = fmt_ci(100 * x$est_adj, 100 * x$lwr_adj, 100 * x$upr_adj),
    not_adjusted = fmt_ci(100 * x$est_nof5, 100 * x$lwr_nof5, 100 * x$upr_nof5),
    difference = sprintf("%.1f", 100 * x$difference)
  )
}

fmt_difference <- function(x) {
  d <- data.table::as.data.table(x)
  d$v <- fmt_ci(d$est, d$lwr, d$upr)
  data.table::dcast(d, outcome ~ wave, value.var = "v")
}

fmt_trajectory_n <- function(x) {
  data.table::data.table(
    trajectory = x$trajectory,
    N_primary = .nature_int(x$N_primary),
    N_complete_case = .nature_int(x$N_complete_case)
  )
}

fmt_ed_table_3 <- function(x) {
  d <- data.table::as.data.table(x)
  d$v <- fmt_ci(d$est, d$lwr, d$upr)
  d[,
    list(
      n_F3 = .nature_int(n[wave == "F3"]),
      F3 = v[wave == "F3"],
      n_F4 = .nature_int(n[wave == "F4"]),
      F4 = v[wave == "F4"]
    ),
    by = list(
      Trajectory = trajectory,
      Outcome = outcome,
      `n in trajectory` = n_trajectory
    )
  ]
}

fmt_max_fmi <- function(x) {
  v <- stats::setNames(x$value, x$item)
  data.table::data.table(
    item = c(
      "Max FMI across MI estimands, %",
      "m (imputations)",
      "maxit (MICE iterations)"
    ),
    value = c(sprintf("%.1f", 100 * v[["max_fmi"]]), v[["m"]], v[["maxit"]])
  )
}

fmt_supp_table_5 <- function(x) {
  lab <- CFG$figure_labels$prex_measure
  d <- data.table::data.table(
    Cohort = x$cohort,
    Item = sprintf("Q%d %s", x$item, x$item_label),
    `Cut-off` = x$cutoff,
    main = fmt_ci(x$main_est, x$main_lwr, x$main_upr),
    d = fmt_ci(x$d_est, x$d_lwr, x$d_upr),
    bound = fmt_ci(x$bound_est, x$bound_lwr, x$bound_upr),
    `P het. (main)` = fmt_pvals(x$main_het),
    `P het. (negative control)` = fmt_pvals(x$d_het),
    `P het. (bound)` = fmt_pvals(x$bound_het),
    `FDR (bound)` = fmt_fdr(x$fdr)
  )
  data.table::setnames(
    d,
    c("main", "d", "bound"),
    unname(lab[c("main", "d", "bound")])
  )
}

fmt_supp_table_6_headline <- function(x) {
  data.table::data.table(
    `EMQ-13 score` = "Sum score",
    `Memory problems, No` = sprintf("%.1f (%.1f)", x$mean_no, x$sd_no),
    `Memory problems, Yes` = sprintf("%.1f (%.1f)", x$mean_yes, x$sd_yes),
    `Memory problems, P` = fmt_pvals(x$p)
  )
}

fmt_supp_table_7 <- function(x) {
  data.table::data.table(
    `Characteristic at F5` = x$characteristic,
    Level = x$level,
    `n at F5` = .nature_int(x$n),
    `n completing F6` = .nature_int(x$n_f6),
    `Completed F6, % (95% CI)` = fmt_ci(x$est, x$lwr, x$upr)
  )
}

fmt_supp_fig_2 <- function(x) {
  d <- data.table::as.data.table(x)
  d$v <- fmt_ci(100 * d$estimate, 100 * d$lwr, 100 * d$upr)
  d$contrast <- paste(d$a, "vs", d$b)
  rng <- function(lo, hi) {
    ifelse(lo == hi, sprintf("%d", lo), sprintf("%d-%d", lo, hi))
  }
  d$n_a <- rng(d$n_a_min, d$n_a_max)
  d$n_b <- rng(d$n_b_min, d$n_b_max)
  d[,
    list(
      main = v[analysis == "main"],
      common_support = v[analysis != "main"],
      n_a_common_support = n_a[analysis != "main"],
      n_b_common_support = n_b[analysis != "main"]
    ),
    by = list(outcome, contrast)
  ]
}

.stack_fit_component <- function(fit_results, arms, outcomes, comp, cfg = CFG) {
  rows <- list()
  for (a in arms) {
    for (oc in outcomes) {
      r <- fit_results[[sprintf("fit__%s__%s", a, oc)]]
      tab <- if (is.null(r)) NULL else r[[comp]]
      if (is.null(tab) || !nrow(tab)) {
        next
      }
      rows[[length(rows) + 1L]] <- cbind(
        arm = a,
        outcome = .outcome_label(oc),
        as.data.table(copy(tab))
      )
    }
  }
  if (!length(rows)) {
    return(NULL)
  }
  rbindlist(rows, fill = TRUE)
}

prep_p_values <- function(prex_fits, cfg = CFG) {
  cols <- cfg$figure_labels$fig3_column
  rbindlist(lapply(cfg$outcomes_prex, function(oc) {
    eq <- prex_fits[[sprintf("prex__bss_vax2p_mi__base__%s", oc)]]$equality
    eq <- eq[match(names(cols), measure)]
    pooled <- !is.na(eq$df_denom)
    eq[, .(
      figure = "Figure_3",
      panel = substr(unname(cols[measure]), 1L, 1L),
      cohort = cfg$figure_labels$arm[["bss_vax2p_mi"]],
      outcome = .outcome_label(oc),
      facet = gsub("\n", " ", unname(cols[measure]), fixed = TRUE),
      test = paste0(
        "Cochran's Q test of heterogeneity between the five increments",
        ifelse(
          pooled,
          ", D1-combined over imputations (F test)",
          " (chi-squared test)"
        )
      ),
      df1 = df,
      df2 = df_denom,
      statistic = stat,
      P = p,
      P_printed = .fig3_p_text(p)
    )]
  }))
}

prep_fig_attribution_bars_points <- function(fit_results, cohorts, cfg = CFG) {
  d <- cohorts$bss_vax2p_mi
  rbindlist(lapply(cfg$outcomes, function(oc) {
    r <- fit_results[[sprintf("fit__bss_vax2p_mi__%s", oc)]]
    dt <- .figure_3_panel_attribution(r, d, cfg, return_data = TRUE)
    cbind(outcome = .outcome_label(oc), dt)
  }))
}

.ed_fig_2_sheets <- function(cc, cfg = CFG) {
  d2 <- copy(cc)
  form_dates <- rbindlist(lapply(c("f3", "f4", "f5", "f6"), function(w) {
    x <- as.integer(d2[[paste0(w, "_form_created")]])
    x <- x[!is.na(x)]
    if (!length(x)) {
      return(NULL)
    }
    q <- quantile(x, c(.1, .5, .9), type = 7)
    data.table(
      wave = toupper(w),
      n = length(x),
      date_q10 = as.Date(q[1], origin = "1970-01-01"),
      date_median = as.Date(q[2], origin = "1970-01-01"),
      date_q90 = as.Date(q[3], origin = "1970-01-01")
    )
  }))
  di <- d2[!is.na(t_last) & as.character(covinteraction) != "0->0"]
  tlast_q <- function(sub, grp) {
    qq <- quantile(sub$t_last, c(.1, .5, .9), type = 7)
    data.table(
      group = grp,
      n = nrow(sub),
      t_last_q10 = qq[1],
      t_last_median = qq[2],
      t_last_q90 = qq[3]
    )
  }
  tlast_by_group <- rbind(
    tlast_q(di, "All infected"),
    rbindlist(lapply(
      intersect(cfg$cov_levels, unique(as.character(di$covinteraction))),
      function(g) tlast_q(di[as.character(covinteraction) == g], g)
    ))
  )
  list(form_dates = form_dates, tlast = tlast_by_group)
}

.f5_adjustment_sheet <- function(fit_results, cfg = CFG) {
  keyc <- c("arm", "outcome", "row", "prior", "a", "b")
  ocs <- cfg$outcomes
  mi <- "bss_vax2p_mi"
  f5adj <- .stack_fit_component(fit_results, mi, ocs, "contrasts", cfg)
  nof5 <- .stack_fit_component(fit_results, mi, ocs, "contrasts_nof5", cfg)
  merge(
    f5adj[, c(keyc, "estimate", "lwr", "upr"), with = FALSE],
    nof5[, c(keyc, "estimate", "lwr", "upr"), with = FALSE],
    by = keyc,
    suffixes = c("_f5adj", "_nof5")
  )[, delta_nof5_minus_f5adj := estimate_nof5 - estimate_f5adj][]
}

.waning_assumption_sheet <- function(wa, cfg = CFG) {
  wa <- as.data.table(wa)
  rbindlist(
    lapply(cfg$outcomes, function(oc) {
      cbind(
        outcome = .outcome_label(oc),
        wa[outcome == oc, setdiff(names(wa), "outcome"), with = FALSE]
      )
    }),
    fill = TRUE
  )
}

data_sheets <- function(res, fit_results, prex_fits, cfg = CFG) {
  mi <- "bss_vax2p_mi"
  ocs <- cfg$outcomes
  all_arms <- names(cfg$arms)
  stack <- function(arms, comp) {
    .stack_fit_component(fit_results, arms, ocs, comp, cfg)
  }
  ed2 <- .ed_fig_2_sheets(res$tables_input$bss_vax2p_cc, cfg)
  list(
    Figure_1_exclusions = res$exclusion_log,
    Figure_2_prevalence = res$fig2$prevalence,
    Figure_2_difference = res$fig2$difference,
    Figure_2_exposure = res$fig2$exposure,
    Figure_3_negative_control = prep_figure_3(prex_fits, cfg),
    Figure_4_emq13_items = fig4_data(prex_fits, cfg),
    ED_Fig_2_form_dates = ed2$form_dates,
    ED_Fig_2_tlast = ed2$tlast,
    ED_Fig_4_waning = stack("bss_vax2p_cc", "waning"),
    ED_Fig_4_assumption = .waning_assumption_sheet(res$waning_assumption, cfg),
    ED_Fig_5_predictions = stack(mi, "preds_t1"),
    ED_Fig_5_contrasts = stack(mi, "contrasts"),
    Supplementary_Fig_1_predictions = stack(all_arms, "preds_t1"),
    Supplementary_Fig_1_contrasts = stack(all_arms, "contrasts"),
    Supplementary_Fig_2_contrasts = prep_supp_fig_2(fit_results, cfg),
    ED_Fig_6_f5_adjustment = .f5_adjustment_sheet(fit_results, cfg),
    ED_Fig_7_attribution = stack(mi, "paf_pooled"),
    ED_Fig_7_bars_points = prep_fig_attribution_bars_points(
      fit_results,
      res$tables_input,
      cfg
    ),
    P_values = prep_p_values(prex_fits, cfg),
    Diagnostic_MICE_trace = prep_mice_trace(res$mice_diagnostics, cfg)
  )
}

.v69_sheet_name <- function(x) {
  x <- sub("^Figure_([0-9]+)_", "fig_\\1_", x)
  x <- sub("^ED_Fig_([0-9]+)_", "fig_ed\\1_", x)
  sub("^Supplementary_Fig_([0-9]+)_", "fig_s\\1_", x)
}

.write_data_book <- function(sheets, path) {
  wb <- openxlsx::createWorkbook()
  for (nm in names(sheets)) {
    tab <- sheets[[nm]]
    openxlsx::addWorksheet(wb, nm)
    if (!is.null(tab) && nrow(tab)) {
      openxlsx::writeData(wb, nm, as.data.frame(tab))
      openxlsx::freezePane(wb, nm, firstRow = TRUE)
    } else {
      openxlsx::writeData(
        wb,
        nm,
        data.frame(note = "no data for this figure on this run")
      )
    }
  }
  openxlsx::saveWorkbook(wb, path, overwrite = TRUE)
}

write_data_xlsx <- function(sheets, dir) {
  figs <- sheets[setdiff(names(sheets), c("P_values", "Diagnostic_MICE_trace"))]
  names(figs) <- .v69_sheet_name(names(figs))
  .write_data_book(figs, file.path(dir, .DISPLAY_FILES[["data"]]))
  .write_data_book(
    sheets["P_values"],
    file.path(dir, .DISPLAY_FILES[["p_values"]])
  )
}

.dot_plot_page <- function(fit_results, arms, outcomes, titles, cfg = CFG) {
  panels <- lapply(seq_along(arms), function(i) {
    r <- fit_results[[sprintf("fit__%s__%s", arms[i], outcomes[i])]]
    .trajectory_dot_plot(r, cfg, title = titles[i])
  })
  n_pan <- length(panels)
  for (pi in seq_len(n_pan)) {
    panels[[pi]] <- panels[[pi]] + theme(axis.title.y = element_blank())
    if (pi != n_pan) {
      panels[[pi]] <- panels[[pi]] + theme(axis.title.x = element_blank())
    }
  }
  page <- patchwork::wrap_plots(panels, ncol = 1) +
    patchwork::plot_layout(guides = "collect")
  page <- page & theme(legend.position = "bottom")
  gridExtra::arrangeGrob(
    patchwork::patchworkGrob(pbn::stamp_fake(page)),
    left = grid::textGrob(
      "Risk difference, pp (95% CI)",
      rot = 90,
      gp = grid::gpar(fontsize = 7)
    )
  )
}

write_supplement_by_arm_1yr <- function(fit_results, dir, cfg = CFG) {
  arms <- names(cfg$arms)
  pg <- .dot_plot_page(
    fit_results,
    arms,
    rep(cfg$headline_outcome, length(arms)),
    .panel_title(letters[seq_along(arms)], cfg$figure_labels$arm[arms]),
    cfg
  )
  .save_fig(pg, "supp_fig_1", 216, dir)
}

write_ed_fig_5_all_outcomes <- function(fit_results, dir, cfg = CFG) {
  oc_order <- cfg$outcomes
  oc_lab <- .outcome_label(oc_order)
  oc_lab[oc_lab == "One or more symptoms"] <-
    "One or more symptoms (memory, concentration, fatigue)"
  pg <- .dot_plot_page(
    fit_results,
    rep("bss_vax2p_mi", length(oc_order)),
    oc_order,
    .panel_title(letters[seq_along(oc_order)], oc_lab),
    cfg
  )
  .save_fig(pg, "ed_fig_5", 216, dir)
}

.dot_plot_facets <- function() levels(COV_TAXONOMY$f5_label)[1:3]

.dot_plot_points <- function(fit_res) {
  sib <- c("0" = "0->0", "1" = "1->1", "2" = "2->2")
  tax <- add_cov_taxonomy(copy(fit_res$preds_t1))
  tax[, cov_chr := as.character(covinteraction)]
  pd <- tax[f5_count %in% c("0", "1", "2")]
  pd[, sibling := sib[as.character(f5_count)]]
  pd[, is_ref := cov_chr == sibling]
  pd[, final_x := factor(f6_count, levels = c("0", "1", "2", "3+"))]
  ck <- if (is.null(fit_res$contrasts) || !nrow(fit_res$contrasts)) {
    data.table(
      a = character(),
      b = character(),
      c_est = numeric(),
      c_lwr = numeric(),
      c_upr = numeric()
    )
  } else {
    fit_res$contrasts[, .(a, b, c_est = estimate, c_lwr = lwr, c_upr = upr)]
  }
  pd <- merge(
    pd,
    ck,
    by.x = c("cov_chr", "sibling"),
    by.y = c("a", "b"),
    all.x = TRUE,
    sort = FALSE
  )
  pd[, eff := fifelse(is_ref, 0, c_est)]
  pd[, lo := fifelse(is_ref, NA_real_, c_lwr)]
  pd[, hi := fifelse(is_ref, NA_real_, c_upr)]
  pd[,
    grp := factor(
      fifelse(is_ref, "No (reference)", "Yes"),
      levels = c("No (reference)", "Yes")
    )
  ]
  pd <- pd[is_ref | !is.na(c_est)]
  setorder(pd, f5_label, final_x)
  pd[, f5_label := factor(as.character(f5_label), levels = .dot_plot_facets())]
  pd
}

.dot_plot_brackets <- function(pd, cts) {
  if (is.null(cts) || !nrow(cts)) {
    return(NULL)
  }
  x_lookup <- setNames(as.integer(pd$final_x), pd$cov_chr)
  panel_lookup <- setNames(as.character(pd$f5_label), pd$cov_chr)
  dot_top <- setNames(100 * fifelse(is.na(pd$hi), pd$eff, pd$hi), pd$cov_chr)
  steps <- data.table(
    row = c(
      "1 new infection",
      "step from 1 new",
      "1 new infection",
      "step from 1 new",
      "1+ new infections"
    ),
    prior = c("0", "0", "1", "1", "2"),
    from_cv = c("0->0", "0->1", "1->1", "1->2", "2->2"),
    to_cv = c("0->1", "0->2", "1->2", "1->3+", "2->3+")
  )
  rbindlist(lapply(seq_len(nrow(steps)), function(i) {
    s <- steps[i]
    hit <- cts[row == s$row & prior == s$prior]
    x_from <- x_lookup[s$from_cv]
    x_to <- x_lookup[s$to_cv]
    panel <- panel_lookup[s$to_cv]
    if (nrow(hit) == 0L || anyNA(c(x_from, x_to, panel))) {
      return(NULL)
    }
    data.table(
      f5_label = factor(panel, levels = .dot_plot_facets()),
      x_from = as.numeric(x_from),
      x_to = as.numeric(x_to),
      x_mid = (as.numeric(x_from) + as.numeric(x_to)) / 2,
      diff_pp = 100 * hit$estimate[1L],
      lwr_pp = 100 * hit$lwr[1L],
      upr_pp = 100 * hit$upr[1L],
      anchor = max(dot_top[s$from_cv], dot_top[s$to_cv], na.rm = TRUE)
    )
  }))
}

.max_or_na <- function(x) {
  if (all(is.na(x))) NA_real_ else max(x, na.rm = TRUE)
}

.dot_plot_geometry <- function(pd, brk) {
  y_data_max <- .max_or_na(100 * pd$hi)
  if (!is.finite(y_data_max)) {
    y_data_max <- .max_or_na(100 * pd$eff)
  }
  if (!is.finite(y_data_max)) {
    y_data_max <- 0
  }
  span <- max(y_data_max, 1)
  g <- list(
    gap = 0.13 * span,
    step = 0.36 * span,
    tick = 0.085 * span,
    lab_off = 0.10 * span
  )
  if (is.null(brk) || nrow(brk) == 0L) {
    g$y_upper <- y_data_max * 1.1
    return(g)
  }
  setorder(brk, f5_label, x_from)
  brk[,
    y_line := Reduce(
      function(prev, base) max(base, prev + g$step),
      (anchor + g$gap)[-1L],
      accumulate = TRUE,
      init = anchor[1L] + g$gap
    ),
    by = f5_label
  ]
  brk[,
    lbl := sprintf(
      "%+.1f pp (%s)",
      diff_pp,
      .nature_interval(sprintf("%.1f", lwr_pp), sprintf("%.1f", upr_pp))
    )
  ]
  g$y_upper <- max(brk$y_line) + g$lab_off + 0.22 * span
  g
}

.trajectory_dot_plot <- function(fit_res, cfg = CFG, title = NULL) {
  pd <- .dot_plot_points(fit_res)
  brk <- .dot_plot_brackets(pd, fit_res$contrasts)
  g <- .dot_plot_geometry(pd, brk)
  pal <- c("No (reference)" = "black", "Yes" = COLOR_RED)

  q <- ggplot(pd, aes(x = final_x, y = 100 * eff, colour = grp)) +
    geom_hline(yintercept = 0, linetype = "dashed", colour = "grey30") +
    geom_point(size = .POINT_SIZE) +
    geom_errorbar(
      aes(ymin = 100 * lo, ymax = 100 * hi),
      width = 0.15,
      linewidth = 0.3,
      na.rm = TRUE
    ) +
    facet_wrap(
      ~f5_label,
      nrow = 1,
      drop = FALSE,
      axes = "all",
      axis.labels = "all"
    ) +
    scale_colour_manual("New infection between F5 and F6", values = pal) +
    scale_y_continuous(
      "Risk difference, pp (95% CI)",
      breaks = .pretty_breaks,
      limits = .pretty_limits,
      labels = .nature_axis,
      minor_breaks = NULL
    ) +
    scale_x_discrete(
      "Number of infections at F6",
      drop = FALSE,
      expand = expansion(add = c(0.55, 0.6))
    ) +
    expand_limits(y = c(0, g$y_upper)) +
    theme_nature() +
    .title_tag(title) +
    theme(
      legend.position = "bottom",
      strip.background = element_rect(fill = "grey92", colour = NA),
      panel.spacing.x = unit(0.6, "lines"),
      plot.margin = margin(2, 4, 1, 4)
    )
  if (is.null(brk) || nrow(brk) == 0L) {
    return(q)
  }
  q +
    geom_segment(
      data = brk,
      inherit.aes = FALSE,
      aes(x = x_from, xend = x_to, y = y_line, yend = y_line),
      colour = COLOR_RED,
      linewidth = 0.3
    ) +
    geom_segment(
      data = brk,
      inherit.aes = FALSE,
      aes(x = x_from, xend = x_from, y = y_line, yend = y_line - g$tick),
      colour = COLOR_RED,
      linewidth = 0.3
    ) +
    geom_segment(
      data = brk,
      inherit.aes = FALSE,
      aes(x = x_to, xend = x_to, y = y_line, yend = y_line - g$tick),
      colour = COLOR_RED,
      linewidth = 0.3
    ) +
    geom_text(
      data = brk,
      inherit.aes = FALSE,
      aes(x = x_mid, y = y_line + g$lab_off, label = lbl),
      colour = COLOR_RED,
      size = 2,
      vjust = 0
    )
}

.observed_prev_by_wave <- function(obs_dt, outcome_name, weights = NULL) {
  if (is.null(obs_dt)) {
    return(data.table())
  }
  rows <- lapply(c("f3", "f4", "f5", "f6"), function(w) {
    .wave_outcome_rows(obs_dt, w, outcome_name)
  })
  rows <- rows[!vapply(rows, is.null, logical(1L))]
  if (length(rows) == 0L) {
    return(data.table())
  }
  long <- rbindlist(rows)
  dates <- long[,
    .(d_med = as.Date(stats::median(as.integer(fdate)), origin = "1970-01-01")),
    by = wave
  ]
  if (is.null(weights)) {
    by_wave <- long[,
      .(n = .N, prev = mean(outcome == 1L, na.rm = TRUE)),
      by = wave
    ]
  } else {
    cells <- long[,
      .(prev = mean(outcome == 1L, na.rm = TRUE), n = .N),
      by = .(wave, c_age, gen_gender)
    ]
    by_wave <- cells[,
      .(
        n = sum(n),
        prev = .agesex_std(
          .SD,
          "prev",
          weights,
          by = c("c_age", "gen_gender")
        )
      ),
      by = wave
    ]
  }
  by_wave <- merge(by_wave, dates, by = "wave")
  by_wave <- by_wave[n >= 30L & is.finite(prev)]
  setorder(by_wave, d_med)
  by_wave
}

.wave_outcome_rows <- function(d, w, outcome_name) {
  form_col <- sprintf("%s_form_created", w)
  if (!form_col %in% names(d)) {
    return(NULL)
  }
  vec <- .wave_outcome_vec(d, w, outcome_name)
  if (is.null(vec)) {
    return(NULL)
  }
  fd <- d[[form_col]]
  age <- d$c_age
  sex <- d$gen_gender
  keep <- !is.na(vec) & !is.na(fd) & !is.na(age) & !is.na(sex)
  if (!any(keep)) {
    return(NULL)
  }
  data.table(
    wave = w,
    fdate = fd[keep],
    outcome = vec[keep],
    c_age = age[keep],
    gen_gender = sex[keep]
  )
}

.wave_outcome_vec <- function(d, w, outcome_name) {
  if (outcome_name != "f6_symptoms_combined3w") {
    col <- sub("^f6_", paste0(w, "_"), outcome_name)
    return(if (col %in% names(d)) as.integer(d[[col]]) else NULL)
  }
  cols <- paste0(
    w,
    c("_symptoms_fatigue3w", "_symptoms_memory3w", "_symptoms_concentration3w")
  )
  if (!all(cols %in% names(d))) {
    return(NULL)
  }
  ok <- complete.cases(d[, ..cols])
  v <- rep(NA_integer_, nrow(d))
  v[ok] <- as.integer(rowSums(d[ok, ..cols] == 1L) >= 1L)
  v
}

.ed_fig_7_segments <- function(paf_pooled) {
  e <- paf_pooled[stratum == "Overall"]
  pick <- function(q) e$est[match(q, e$quantity)]
  value <- c(
    pick("prev_main") - pick("ap_main"),
    pick("ap_nc"),
    pick("ap_diff")
  )
  data.table(
    quantity = c("f6_not", "f6_nc", "f6_attr"),
    component = names(PAL_ATTR),
    value = value,
    base = c(0, cumsum(value)[-3L])
  )
}

.figure_3_panel_attribution <- function(
  fit_res,
  obs_dt = NULL,
  cfg = CFG,
  title = "Attribution of symptom prevalence",
  return_data = FALSE
) {
  weights <- cfg$norway_pop_full[, .(c_age, gen_gender, wt = pop_cell)]
  seg <- .ed_fig_7_segments(fit_res$paf_pooled)
  f6_pred <- fit_res$paf_pooled[
    stratum == "Overall" & quantity == "prev_main",
    est
  ]

  obs <- .observed_prev_by_wave(
    obs_dt,
    fit_res$outcome %||% cfg$headline_outcome,
    weights = weights
  )
  f6_date <- if (nrow(obs) > 0L && "f6" %in% obs$wave) {
    obs[wave == "f6", d_med]
  } else {
    as.Date(stats::median(as.integer(obs_dt$f6_form_created), na.rm = TRUE))
  }
  x_end <- max(obs_dt$f6_form_created, f6_date + 200, na.rm = TRUE)

  bar_dt <- copy(seg)
  bar_dt[, d_med := f6_date]
  bar_dt[, half_width := fifelse(value < 0, 40, 65)]
  bar_dt <- bar_dt[order(value < 0)]
  bar_dt[, component := factor(component, levels = rev(names(PAL_ATTR)))]
  bar_dt[, lbl := sprintf("%.0f pp", 100 * value)]
  bar_dt[abs(value) < 0.03, lbl := ""]
  bar_dt[, y_lab := 100 * (base + value / 2)]

  obs_line <- if (nrow(obs) > 0L) {
    obs[wave != "f6", .(wave, d_med, prev)]
  } else {
    data.table(
      wave = character(),
      d_med = as.Date(character()),
      prev = numeric()
    )
  }
  setorder(obs_line, d_med)
  has_obs <- nrow(obs_line) > 0L
  lt_model <- "Modelled prevalence (F6)"
  f6_pt <- data.table(wave = "f6", d_med = f6_date, prev = f6_pred)
  lt_baseline <- if (has_obs) {
    sprintf("Observed prevalence (%s)", toupper(obs_line[1L, wave]))
  } else {
    character(0)
  }
  lt_trend <- if (has_obs) {
    sprintf(
      "Observed prevalence (%s to %s)",
      toupper(obs_line[1L, wave]),
      toupper(obs_line[.N, wave])
    )
  } else {
    character(0)
  }
  ref_dt <- data.table(yint = 100 * obs_line[seq_len(has_obs), prev])
  ref_dt[, kind := rep(lt_baseline, nrow(ref_dt))]
  obs_line[, kind := rep(lt_trend, nrow(obs_line))]
  mod_line <- if (has_obs) {
    rbindlist(list(obs_line[.N, .(wave, d_med, prev)], f6_pt))
  } else {
    f6_pt[0L]
  }
  mod_line[, kind := rep(lt_model, nrow(mod_line))]
  pt_dt <- rbindlist(
    list(obs_line[, .(wave, d_med, prev)], f6_pt),
    use.names = TRUE
  )
  pt_dt[, lbl := fifelse(wave == "f6", "F6 (modelled)", toupper(wave))]
  if (isTRUE(return_data)) {
    return(rbindlist(list(
      data.table(
        element = "F6 bar",
        quantity = c("f6_pred", seg$quantity),
        label = c("Modelled prevalence (bar top)", seg$component),
        wave = "F6",
        d_med = f6_date,
        prevalence = c(f6_pred, seg$value)
      ),
      pt_dt[, .(
        element = "Point",
        quantity = fifelse(wave == "f6", "f6_pred", "observed_prev"),
        label = fifelse(
          wave == "f6",
          "Modelled prevalence (F6)",
          "Observed prevalence"
        ),
        wave = toupper(wave),
        d_med,
        prevalence = prev
      )]
    )))
  }
  pt_dt[, `:=`(
    lbl_x = d_med + fifelse(wave == "f6", 80, 0),
    lbl_h = fifelse(wave == "f6", 0, 0.5),
    lbl_v = fifelse(wave == "f6", 0.5, -1)
  )]

  q <- ggplot() +
    geom_rect(
      data = bar_dt,
      aes(
        xmin = d_med - half_width,
        xmax = d_med + half_width,
        ymin = 100 * base,
        ymax = 100 * (base + value),
        fill = component
      ),
      colour = "grey30"
    ) +
    geom_text(
      data = bar_dt[nzchar(lbl)],
      aes(x = d_med - 75, y = y_lab, label = lbl),
      colour = "black",
      size = 2,
      hjust = 1
    ) +
    geom_hline(
      data = ref_dt,
      aes(yintercept = yint, linetype = kind),
      colour = "grey40"
    ) +
    geom_line(
      data = obs_line,
      aes(x = d_med, y = 100 * prev, linetype = kind),
      colour = "black",
      linewidth = 0.4
    ) +
    geom_line(
      data = mod_line,
      aes(x = d_med, y = 100 * prev, linetype = kind),
      colour = "black",
      linewidth = 0.4
    ) +
    geom_point(
      data = pt_dt,
      aes(x = d_med, y = 100 * prev),
      colour = "black",
      size = .POINT_SIZE
    ) +
    geom_text(
      data = pt_dt,
      aes(x = lbl_x, y = 100 * prev, label = lbl, hjust = lbl_h, vjust = lbl_v),
      size = 2,
      colour = "black"
    )
  q <- q +
    scale_fill_manual(NULL, values = PAL_ATTR) +
    scale_x_date(date_breaks = "1 year", date_labels = "%Y") +
    scale_y_continuous(
      breaks = .pretty_breaks,
      limits = .pretty_limits,
      labels = .nature_axis,
      expand = expansion(mult = c(0, 0.1))
    ) +
    expand_limits(y = 0) +
    coord_cartesian(
      xlim = c(as.Date("2020-07-01"), x_end)
    ) +
    labs(x = NULL, y = "Age-sex standardized prevalence (%)") +
    guides(fill = guide_legend(reverse = TRUE)) +
    theme_nature() +
    .title_tag(title) +
    theme(
      legend.position = "bottom",
      legend.direction = "horizontal",
      legend.box = "vertical",
      legend.box.just = "left",
      legend.spacing.y = unit(2, "pt"),
      legend.key.spacing.x = unit(8, "pt")
    )
  if (has_obs) {
    lt_breaks <- c(lt_baseline, lt_trend, lt_model)
    q <- q +
      scale_linetype_manual(
        NULL,
        values = setNames(c("dashed", "solid", "dotted"), lt_breaks),
        breaks = lt_breaks,
        drop = FALSE
      ) +
      guides(
        linetype = guide_legend(
          override.aes = list(
            colour = setNames(c("grey40", "black", "black"), lt_breaks)
          )
        )
      )
  }
  q
}

build_fig_attribution <- function(fit_results, cohorts, dir, cfg = CFG) {
  d <- copy(cohorts$bss_vax2p_mi)
  if (is.null(d) || nrow(d) == 0L) {
    return(NULL)
  }
  oc_order <- cfg$outcomes
  panels <- lapply(seq_along(oc_order), function(i) {
    oc <- oc_order[i]
    r <- fit_results[[sprintf("fit__bss_vax2p_mi__%s", oc)]]
    .figure_3_panel_attribution(
      r,
      d,
      cfg,
      title = .panel_title(letters[i], .outcome_label(oc))
    )
  })
  if (!length(panels)) {
    return(NULL)
  }
  q <- patchwork::wrap_plots(panels, ncol = 2) +
    patchwork::plot_layout(guides = "collect") &
    theme(
      legend.position = "bottom",
      legend.box = "vertical",
      axis.title.y = element_blank()
    )
  q <- gridExtra::arrangeGrob(
    patchwork::patchworkGrob(pbn::stamp_fake(q)),
    left = grid::textGrob(
      "Age-sex standardized prevalence (%)",
      rot = 90,
      gp = grid::gpar(fontsize = 7)
    )
  )
  .save_fig(q, "ed_fig_7", 186, dir)
}

.figure_3_panel_waning <- function(
  fit_res,
  cfg = CFG,
  title = "Waning effect of a new infection, by number of infections at F5"
) {
  w <- add_cov_taxonomy(copy(fit_res$waning))
  if (nrow(w) == 0L) {
    return(ggplot() + theme_void() + .title_tag(title))
  }
  f5_lab_levels <- setdiff(levels(COV_TAXONOMY$f5_label), "3+ infections at F5")
  w_curves <- w[!is.na(f6_count_curve) & f5_label %in% f5_lab_levels]
  w_curves[, f5_label := factor(as.character(f5_label), levels = f5_lab_levels)]
  if (nrow(w_curves) == 0L) {
    return(ggplot() + theme_void() + .title_tag(title))
  }
  t_cap <- cfg$t_last_pred_cap
  y_rng <- range(
    c(0, 100 * w_curves[t_last <= t_cap, c(excess_lwr, excess_upr)]),
    na.rm = TRUE
  )
  blank_dt <- CJ(
    f5_label = factor(f5_lab_levels, levels = f5_lab_levels),
    t_last = 0,
    yb = y_rng
  )

  q <- ggplot(
    w_curves,
    aes(
      x = t_last,
      y = 100 * excess,
      ymin = 100 * excess_lwr,
      ymax = 100 * excess_upr,
      colour = f6_count_curve,
      fill = f6_count_curve,
      linetype = f6_count_curve
    )
  ) +
    geom_hline(yintercept = 0, linetype = "dashed", colour = "grey30") +
    geom_ribbon(alpha = 0.15, colour = NA, show.legend = FALSE) +
    geom_line(linewidth = 0.5) +
    geom_blank(data = blank_dt, inherit.aes = FALSE, aes(x = t_last, y = yb)) +
    scale_colour_manual(
      "Total infections at F6",
      values = PAL_F6,
      drop = FALSE
    ) +
    scale_fill_manual(values = PAL_F6, guide = "none") +
    scale_linetype_manual(
      "Total infections at F6",
      values = LTY_F6_LONG,
      drop = FALSE
    ) +
    facet_wrap(
      ~f5_label,
      nrow = 1,
      scales = "free",
      drop = FALSE,
      axes = "all",
      axis.labels = "all"
    ) +
    scale_x_continuous(
      breaks = seq(0, t_cap, by = 1),
      limits = c(0, t_cap),
      expand = expansion(mult = c(0.02, 0.02))
    ) +
    scale_y_continuous(
      breaks = .pretty_breaks,
      limits = .pretty_limits,
      labels = .nature_axis
    ) +
    labs(x = cfg$figure_labels$t_last, y = "Excess prevalence (pp)") +
    theme_nature() +
    .title_tag(title) +
    theme(
      legend.position = "right",
      legend.key.width = unit(0.8, "cm"),
      strip.background = element_rect(fill = "grey92", colour = NA),
      panel.spacing.x = unit(0.6, "lines"),
      panel.spacing.y = unit(0.8, "lines")
    )
  q
}

.fig_form_dates_panel <- function(cohorts, cfg = CFG) {
  d <- copy(cohorts$bss_vax2p_cc)
  d_long <- rbind(
    d[, .(date = f3_form_created, wave = "F3")],
    d[, .(date = f4_form_created, wave = "F4")],
    d[, .(date = f5_form_created, wave = "F5")],
    d[, .(date = f6_form_created, wave = "F6")]
  )[!is.na(date)]
  if (nrow(d_long) == 0L) {
    return(NULL)
  }
  d_long[, wave := factor(wave, levels = c("F3", "F4", "F5", "F6"))]
  ggplot(d_long, aes(x = date, fill = wave)) +
    geom_histogram(binwidth = 14, position = "identity", alpha = 0.7) +
    scale_fill_viridis_d("Questionnaire", end = 0.9) +
    scale_x_date(date_breaks = "1 year", date_labels = "%Y") +
    scale_y_continuous(labels = .nature_axis) +
    labs(x = "Form completion date", y = "Count") +
    theme_nature() +
    .title_tag(.panel_title("a", "F3, F4, F5 and F6 form-completion dates"))
}

.fig_tlast_panel <- function(cohorts, cfg = CFG) {
  d <- copy(cohorts$bss_vax2p_cc)
  d <- d[!is.na(t_last) & any_infection == 1]
  if (nrow(d) == 0L) {
    return(NULL)
  }
  traj_levels <- intersect(
    cfg$cov_levels,
    as.character(unique(d$covinteraction))
  )
  panel_levels <- c("All infected", traj_levels)
  dd <- rbind(
    copy(d)[, .(t_last, facet_grp = "All infected")],
    copy(d)[, .(t_last, facet_grp = as.character(covinteraction))]
  )
  dd[, facet_grp := factor(facet_grp, levels = panel_levels)]

  x_top <- max(cfg$t_last_cap + 0.5, max(d$t_last, na.rm = TRUE))
  ggplot(dd, aes(x = t_last)) +
    geom_histogram(
      binwidth = 1 / 3,
      boundary = 0,
      fill = COLOR_RED,
      colour = "white"
    ) +
    facet_wrap(
      ~facet_grp,
      scales = "free_y",
      labeller = ggplot2::as_labeller(.arrow),
      axes = "all",
      axis.labels = "all"
    ) +
    scale_y_continuous(labels = .nature_axis) +
    scale_x_continuous(
      breaks = seq(0, ceiling(x_top), 1),
      minor_breaks = NULL
    ) +
    coord_cartesian(xlim = c(0, x_top)) +
    labs(x = cfg$figure_labels$t_last, y = "Count") +
    theme_nature() +
    .title_tag(.panel_title(
      "b",
      "Years since most recent infection, all infected and by trajectory"
    ))
}

build_fig_form_dates_and_tlast <- function(cohorts, dir, cfg = CFG) {
  q <- patchwork::wrap_plots(
    .fig_form_dates_panel(cohorts, cfg),
    .fig_tlast_panel(cohorts, cfg),
    ncol = 1,
    heights = c(0.8, 1.2)
  )

  .save_fig(q, "ed_fig_2", 220, dir)
}

.waning_models <- function(cfg = CFG) {
  unname(cfg$figure_labels$model[c("primary", "count", "f5")])
}

.waning_assumption_panel <- function(wa, cfg = CFG, title = NULL) {
  models <- .waning_models(cfg)
  t_grid <- seq(0, cfg$t_last_pred_cap, length.out = 50)
  panel_levels <- c("F5 = 0 infections", "F5 = 1 infection", "F5 = 2 infections")
  plot_dt <- copy(as.data.table(wa))
  plot_dt[, cv := covinteraction]
  plot_dt[, panel := factor(panel, levels = panel_levels)]
  plot_dt[, model := factor(model, levels = models)]
  coarse_t <- t_grid[round(seq(1, length(t_grid), length.out = 7))]
  plot_dt[,
    count := factor(count, levels = c("1", "2", "3+"), labels = names(PAL_F6))
  ]
  pts_dt <- plot_dt[t_last %in% coarse_t]

  ggplot(plot_dt, aes(x = t_last, y = 100 * pred, colour = count)) +
    geom_line(aes(linewidth = model, group = interaction(cv, model))) +
    geom_point(
      data = pts_dt,
      aes(shape = model),
      size = .POINT_SIZE,
      stroke = 0.4
    ) +
    facet_wrap(~panel, ncol = 3, axes = "all", axis.labels = "all") +
    scale_colour_manual(
      "Total infections at F6",
      values = PAL_F6,
      drop = FALSE,
      guide = "none"
    ) +
    scale_linewidth_manual(
      "Model",
      values = setNames(c(0.9, 0.35, 0.35), models),
      drop = FALSE
    ) +
    scale_shape_manual(
      "Model",
      values = setNames(c(NA, 16, 17), models),
      drop = FALSE,
      na.translate = FALSE
    ) +
    expand_limits(y = 0) +
    coord_cartesian(xlim = c(0, cfg$t_last_pred_cap)) +
    labs(x = cfg$figure_labels$t_last, y = "Predicted prevalence (%)") +
    theme_nature() +
    .title_tag(title)
}

write_fig_waning_works <- function(fit_results, wa, dir, cfg = CFG) {
  oc_order <- cfg$outcomes
  panels <- list()
  for (k in seq_along(oc_order)) {
    oc <- oc_order[k]
    lab <- .outcome_label(oc)
    q_ac <- .waning_assumption_panel(
      wa[wa$outcome == oc, ],
      cfg,
      title = .panel_title(
        letters[2L * k - 1L],
        paste0(lab, ", predicted prevalence by waning model")
      )
    )
    r <- fit_results[[sprintf("fit__bss_vax2p_cc__%s", oc)]]
    q_wn <- .figure_3_panel_waning(
      r,
      cfg,
      title = .panel_title(
        letters[2L * k],
        paste0(lab, ", excess prevalence over never-infected")
      )
    )
    if (k < length(oc_order)) {
      q_ac <- q_ac + theme(axis.title.x = element_blank())
      q_wn <- q_wn + theme(axis.title.x = element_blank())
    }
    panels <- c(panels, list(q_ac, q_wn))
  }
  page <- patchwork::wrap_plots(panels, ncol = 2, byrow = TRUE) +
    patchwork::plot_layout(guides = "collect") &
    theme(legend.position = "bottom", legend.box = "vertical")
  .save_fig(page, "ed_fig_4", 170, dir)
}

.F5ADJUST_SPEC <- c(
  "Adjusted for symptoms at F5" = "#2C3E50",
  "Not adjusted for symptoms at F5" = "#E67E22"
)

build_fig_f5adjust_check <- function(fit_results, dir, cfg = CFG) {
  arm <- "bss_vax2p_mi"
  oc_order <- cfg$outcomes
  spec_lev <- names(.F5ADJUST_SPEC)
  steps <- Filter(function(m) m$row != "step from 1 new", cfg$contrasts_def)
  step_lab <- function(a, b) .arrow(sprintf("%s vs %s", a, b))
  step_lev <- vapply(steps, function(m) step_lab(m$a, m$b), character(1L))
  keep_ab <- vapply(steps, function(m) paste(m$a, m$b), character(1L))

  pd <- rbindlist(
    lapply(oc_order, function(oc) {
      r <- fit_results[[sprintf("fit__%s__%s", arm, oc)]]
      grab <- function(tab, spec) {
        x <- copy(as.data.table(tab))[paste(a, b) %in% keep_ab]
        x[, `:=`(outcome = .outcome_label(oc), spec = spec)]
        x
      }
      rbind(
        grab(r$contrasts, spec_lev[1L]),
        grab(r$contrasts_nof5, spec_lev[2L]),
        fill = TRUE
      )
    }),
    fill = TRUE
  )

  pd[, step := factor(step_lab(a, b), levels = step_lev)]
  oc_lev <- .outcome_label(oc_order)
  pd[,
    outcome := factor(
      .panel_title(letters[match(outcome, oc_lev)], outcome),
      levels = .panel_title(letters[seq_along(oc_lev)], oc_lev)
    )
  ]
  pd[, spec := factor(spec, levels = spec_lev)]
  pd[, `:=`(est = 100 * estimate, lo = 100 * lwr, hi = 100 * upr)]

  q <- ggplot(
    pd,
    aes(x = step, y = est, ymin = lo, ymax = hi, colour = spec, shape = spec)
  )
  q <- q + geom_hline(yintercept = 0, linewidth = 0.3, colour = "grey60")
  q <- q +
    geom_linerange(
      position = position_dodge(width = 0.55),
      linewidth = 0.3,
      show.legend = FALSE
    )
  q <- q +
    geom_point(
      position = position_dodge(width = 0.55),
      size = .POINT_SIZE
    )
  q <- q + facet_wrap(~outcome, ncol = 2, axes = "all", axis.labels = "all")
  q <- q + scale_colour_manual(values = .F5ADJUST_SPEC, drop = FALSE)
  q <- q + scale_shape_manual(values = c(19, 1), drop = FALSE)
  q <- q +
    scale_y_continuous(
      breaks = .pretty_breaks,
      limits = .pretty_limits,
      labels = .nature_axis
    )
  q <- q +
    labs(
      x = .arrow("New-infection contrast (infections at F5 -> F6)"),
      y = "Risk difference, pp (95% CI)",
      colour = NULL,
      shape = NULL
    )
  q <- q + theme_nature()
  q <- q +
    theme(
      legend.position = "bottom",
      strip.text = element_text(face = "bold", hjust = 0),
      axis.text.x = element_text(angle = 90, vjust = 0.5, hjust = 1)
    )

  .save_fig(q, "ed_fig_6", 200, dir)
}

prep_supp_fig_2 <- function(fit_results, cfg = CFG) {
  steps <- Filter(function(m) m$row != "step from 1 new", cfg$contrasts_def)
  keep_ab <- vapply(steps, function(m) paste(m$a, m$b), character(1L))
  lab <- cfg$figure_labels$supp_fig_2_analysis
  lab[["restricted"]] <- sprintf(
    lab[["restricted"]],
    .nature_interval(
      format(cfg$common_support[1L]),
      format(cfg$common_support[2L])
    )
  )
  one <- function(oc, ct, nt, an) {
    x <- as.data.table(ct)[
      paste(a, b) %in% keep_ab,
      .(row, prior, a, b, estimate, lwr, upr)
    ]
    nr <- nt[, .(n_min = min(n), n_max = max(n)), by = covinteraction]
    x[
      nr,
      on = c(a = "covinteraction"),
      `:=`(n_a_min = i.n_min, n_a_max = i.n_max)
    ]
    x[
      nr,
      on = c(b = "covinteraction"),
      `:=`(n_b_min = i.n_min, n_b_max = i.n_max)
    ]
    cbind(outcome = .outcome_label(oc), analysis = lab[[an]], x)
  }
  rbindlist(lapply(cfg$outcomes, function(oc) {
    r <- fit_results[[sprintf("fit__bss_vax2p_mi__%s", oc)]]
    cs <- r$common_support
    rbind(
      one(oc, r$contrasts, cs$n_main, "main"),
      one(oc, cs$contrasts, cs$n_window, "restricted")
    )
  }))
}

build_supp_fig_2 <- function(fit_results, dir, cfg = CFG) {
  pd <- prep_supp_fig_2(fit_results, cfg)
  step_lab <- function(a, b) .arrow(sprintf("%s vs %s", a, b))
  pd[, step := factor(step_lab(a, b), levels = unique(step_lab(a, b)))]
  oc_lev <- .outcome_label(cfg$outcomes)
  pd[,
    outcome := factor(
      .panel_title(letters[match(outcome, oc_lev)], outcome),
      levels = .panel_title(letters[seq_along(oc_lev)], oc_lev)
    )
  ]
  an_lev <- unique(pd$analysis)
  pd[, analysis := factor(analysis, levels = an_lev)]
  pd[, `:=`(est = 100 * estimate, lo = 100 * lwr, hi = 100 * upr)]

  q <- ggplot(
    pd,
    aes(
      x = step,
      y = est,
      ymin = lo,
      ymax = hi,
      shape = analysis,
      fill = analysis
    )
  )
  q <- q + geom_hline(yintercept = 0, linewidth = 0.3, colour = "grey60")
  q <- q +
    geom_linerange(
      position = position_dodge(width = 0.55),
      colour = "black",
      linewidth = 0.3,
      show.legend = FALSE
    )
  q <- q +
    geom_point(
      position = position_dodge(width = 0.55),
      colour = "black",
      size = .POINT_SIZE
    )
  q <- q + facet_wrap(~outcome, ncol = 2, axes = "all", axis.labels = "all")
  q <- q + scale_shape_manual(values = setNames(c(21, 24), an_lev))
  q <- q + scale_fill_manual(values = setNames(c("black", "white"), an_lev))
  q <- q +
    scale_y_continuous(
      breaks = .pretty_breaks,
      limits = .pretty_limits,
      labels = .nature_axis
    )
  q <- q +
    labs(
      x = .arrow("New-infection contrast (infections at F5 -> F6)"),
      y = "Risk difference, pp (95% CI)",
      shape = NULL,
      fill = NULL
    )
  q <- q + theme_nature()
  q <- q +
    theme(
      legend.position = "bottom",
      legend.direction = "horizontal",
      strip.text = element_text(face = "bold", hjust = 0),
      axis.text.x = element_text(angle = 90, vjust = 0.5, hjust = 1)
    )

  .save_fig(q, "supp_fig_2", 200, dir)
}

prep_mice_trace <- function(md, cfg = CFG) {
  oc <- cfg$headline_outcome
  cm <- md$chainMean
  cv <- md$chainVar
  vars <- dimnames(cm)[[1L]]
  n_iter <- dim(cm)[2L]
  m <- dim(cm)[3L]
  keep <- vars[vapply(vars, function(v) any(is.finite(cm[v, , ])), logical(1L))]
  if (!length(keep)) {
    return(NULL)
  }
  rbindlist(lapply(keep, function(v) {
    rbindlist(lapply(seq_len(m), function(j) {
      data.table(
        outcome = .outcome_label(oc),
        variable = v,
        imputation = j,
        iter = seq_len(n_iter),
        Mean = as.numeric(cm[v, , j]),
        SD = sqrt(as.numeric(cv[v, , j]))
      )
    }))
  }))
}

build_mice_trace_diagnostic <- function(md, dir, cfg = CFG) {
  pd0 <- prep_mice_trace(md, cfg)
  if (is.null(pd0) || !nrow(pd0)) {
    return(NULL)
  }
  pd <- melt(
    pd0[, .(variable, imp = imputation, iter, Mean, SD)],
    id.vars = c("variable", "imp", "iter"),
    measure.vars = c("Mean", "SD"),
    variable.name = "stat",
    value.name = "value"
  )
  var_lab <- cfg$figure_labels$mice_variable
  vars <- unique(pd0$variable)
  pages <- split(vars, ceiling(seq_along(vars) / 12))
  out <- file.path(dir, .DISPLAY_FILES[["diagnostic_mice_trace"]])
  grDevices::pdf(out, width = 8.5, height = 11, encoding = .PDF_ENCODING)
  for (v in pages) {
    q <- ggplot(
      pd[variable %in% v],
      aes(iter, value, group = imp, colour = factor(imp))
    )
    q <- q + geom_line(linewidth = 0.4, alpha = 0.8, na.rm = TRUE)
    q <- q + geom_point(size = 0.5, alpha = 0.8, na.rm = TRUE)
    q <- q +
      facet_grid(
        variable ~ stat,
        scales = "free_y",
        switch = "y",
        labeller = labeller(
          variable = function(v) {
            stringr::str_wrap(ifelse(v %in% names(var_lab), var_lab[v], v), 22)
          }
        )
      )
    q <- q + scale_colour_viridis_d(guide = "none")
    q <- q + labs(x = "MICE iteration", y = NULL)
    q <- q + theme_bw(14)
    q <- q +
      theme(
        strip.background = element_rect(fill = "grey92", colour = NA),
        strip.text = element_text(face = "bold"),
        strip.text.y.left = element_text(
          face = "bold",
          angle = 0,
          hjust = 0,
          size = 9
        )
      )
    print(pbn::stamp_fake(q))
  }
  invisible(grDevices::dev.off())
  invisible(out)
}

.fig2_panel_col <- function(
  dt,
  ylab,
  show_hline = FALSE,
  show_legend = TRUE
) {
  dummy <- data.table(
    d_med = dt$d_med[1L],
    val = 0,
    panel = dt$panel[1L],
    series = factor(names(.fig2_pal()), levels = names(.fig2_pal()))
  )
  q <- ggplot(dt, aes(d_med, val, colour = series, group = series))
  if (show_hline) {
    q <- q + geom_hline(yintercept = 0, linetype = "dashed", colour = "grey60")
  }
  q <- q +
    geom_line(linewidth = 0.4) +
    geom_errorbar(aes(ymin = lo, ymax = hi), width = 0, linewidth = 0.3) +
    geom_point(size = .POINT_SIZE) +
    geom_line(data = dummy, aes(group = series), alpha = 0, na.rm = TRUE) +
    geom_point(data = dummy, alpha = 0, size = .POINT_SIZE, na.rm = TRUE) +
    facet_wrap(~panel, ncol = 1, axes = "all", axis.labels = "all") +
    scale_colour_manual(
      NULL,
      values = .fig2_pal(),
      limits = names(.fig2_pal()),
      drop = FALSE
    ) +
    scale_x_date(date_breaks = "1 year", date_labels = "%Y") +
    scale_y_continuous(
      breaks = .pretty_breaks,
      limits = if (show_hline) {
        .pretty_limits
      } else {
        function(x) c(0, max(pretty(x)))
      },
      oob = function(x, range) x,
      labels = .nature_axis,
      expand = expansion(mult = c(0, 0.1))
    ) +
    labs(x = NULL, y = ylab) +
    theme_nature() +
    theme(
      strip.background = element_rect(fill = "grey92", colour = NA),
      strip.text = element_text(face = "bold", hjust = 0)
    )
  if (show_legend) {
    q +
      guides(
        colour = guide_legend(
          direction = "vertical",
          ncol = 1,
          override.aes = list(linetype = 1, shape = 16, alpha = 1)
        )
      )
  } else {
    q + guides(colour = "none")
  }
}

build_figure_2 <- function(prepped, cfg = CFG) {
  ocn <- names(.FIG2_OUTCOMES)
  ptag <- c("a", "c", "e", "g")
  dtag <- c("b", "d", "f", "h")
  prev_lab <- setNames(.panel_title(ptag, paste0(ocn, ", prevalence")), ocn)
  diff_lab <- setNames(
    .panel_title(dtag, paste0(ocn, ", difference")),
    ocn
  )

  prev_long <- prepped$prevalence[, .(
    d_med,
    series = group,
    val = prevalence_pct,
    lo = lo_pct,
    hi = hi_pct,
    panel = factor(prev_lab[as.character(outcome)], levels = prev_lab[ocn])
  )]
  diff_long <- prepped$difference[, .(
    d_med,
    series = factor(.FIG2_DIFF_LAB, levels = names(.fig2_pal())),
    val = difference_pp,
    lo = lo_pp,
    hi = hi_pp,
    panel = factor(diff_lab[as.character(outcome)], levels = diff_lab[ocn])
  )]

  xr <- range(prepped$wave_dates$d_med, na.rm = TRUE) + c(-90, 90)

  prev_plot <- .fig2_panel_col(
    prev_long,
    "Age-sex standardized prevalence (%)",
    show_legend = TRUE
  ) +
    coord_cartesian(xlim = xr)
  diff_plot <- .fig2_panel_col(
    diff_long,
    "Difference in prevalences (pp)",
    show_hline = TRUE,
    show_legend = FALSE
  ) +
    coord_cartesian(xlim = xr)

  expo <- .fig2_exposure_panel(prepped$cohort, prepped$wave_dates, cfg) +
    facet_wrap(
      ~panel,
      labeller = ggplot2::as_labeller(function(x) .panel_title("i", x)),
      axes = "all",
      axis.labels = "all"
    ) +
    guides(
      fill = guide_legend(
        title = "SARS-CoV-2 infections",
        title.position = "top",
        direction = "vertical"
      )
    ) +
    coord_cartesian(xlim = xr) +
    scale_y_continuous(
      "Age-sex standardized\nshare of cohort (%)",
      labels = .nature_axis,
      expand = expansion(mult = c(0, 0.14))
    ) +
    theme(strip.text = element_text(face = "bold", hjust = 0))

  patchwork::wrap_plots(prev_plot, diff_plot, expo, patchwork::guide_area()) +
    patchwork::plot_layout(
      design = "AB\nCD",
      heights = c(4, 1.3),
      guides = "collect"
    ) &
    theme(legend.position = "bottom", legend.box = "vertical")
}

write_figure_2 <- function(prepped, dir, cfg = CFG) {
  .save_fig(build_figure_2(prepped, cfg), "figure_2", 230, dir)
}

.fig2_exposure_panel <- function(cohort_dt, wave_dates, cfg = CFG) {
  lv <- c("0", "1", "2", "3+")
  std <- prep_exposure_dist(cohort_dt, cfg)
  if (is.null(std) || nrow(std) == 0L) {
    return(ggplot() + theme_void())
  }
  std <- merge(std, wave_dates[, .(wave, d_med)], by = "wave")
  std[, cnt := factor(cnt, levels = lv)]
  std[, panel := "Cumulative SARS-CoV-2 infections"]
  tags <- std[, .(d_med = d_med[1]), by = wave]

  ggplot(std, aes(x = d_med, y = 100 * frac, fill = cnt)) +
    geom_col(
      width = 130,
      colour = "white",
      linewidth = 0.2,
      position = position_stack(reverse = TRUE)
    ) +
    geom_text(
      data = tags,
      aes(x = d_med, y = 100, label = toupper(wave)),
      inherit.aes = FALSE,
      vjust = -0.5,
      size = 2,
      colour = "black"
    ) +
    facet_wrap(~panel, axes = "all", axis.labels = "all") +
    scale_fill_manual("Infections", values = PAL_EXPOSURE, drop = FALSE) +
    expand_limits(
      y = c(0, 100),
      x = c(as.Date("2020-01-01"), as.Date("2026-12-31"))
    ) +
    scale_x_date(date_breaks = "1 year", date_labels = "%Y") +
    scale_y_continuous(
      "Age-sex standardized\nshare of cohort (%)",
      labels = .nature_axis,
      expand = expansion(mult = c(0, 0.14))
    ) +
    labs(x = NULL) +
    theme_nature() +
    theme(strip.background = element_rect(fill = "grey92", colour = NA))
}

.FIG2_DIFF_LAB <- "Difference (has reported - never reported)"
.fig2_pal <- function() {
  setNames(c("black", COLOR_RED, "#27AE60"), c(.FIG2_GRP, .FIG2_DIFF_LAB))
}

prep_figure_3 <- function(prex_fits, cfg = CFG) {
  cols <- cfg$figure_labels$fig3_column
  rows <- cfg$figure_labels$fig3_row
  rbindlist(lapply(cfg$outcomes_prex, function(oc) {
    r <- prex_fits[[sprintf("prex__bss_vax2p_mi__base__%s", oc)]]
    x <- rbind(
      r$increments[, .(
        row = unname(rows[increment]),
        measure,
        estimate,
        lwr,
        upr
      )],
      r$per_infection[, .(
        row = "Pooled per infection",
        measure,
        estimate,
        lwr,
        upr
      )]
    )
    x[, p_heterogeneity := r$equality$p[match(measure, r$equality$measure)]]
    x[, .(
      outcome = .outcome_label(oc),
      row,
      measure = gsub("\n", " ", unname(cols[measure]), fixed = TRUE),
      estimate_pp = 100 * estimate,
      lwr_pp = 100 * lwr,
      upr_pp = 100 * upr,
      p_heterogeneity,
      heterogeneous = p_heterogeneity < 0.05
    )]
  }))
}

.fig34_marker_scales <- function(keys, cfg = CFG) {
  lab <- unname(cfg$figure_labels$fig34_marker[keys])
  shape <- c(increment = 21, pooled = 21, heterogeneous = 21)[keys]
  fill <- c(increment = "black", pooled = "white", heterogeneous = COLOR_RED)[
    keys
  ]
  list(
    scale_shape_manual(
      name = NULL,
      values = setNames(unname(shape), lab),
      breaks = lab,
      drop = FALSE
    ),
    scale_fill_manual(
      name = NULL,
      values = setNames(unname(fill), lab),
      breaks = lab,
      drop = FALSE
    )
  )
}

.fig3_p_text <- function(p) {
  fifelse(
    p < 0.001,
    "Heterogeneity, P < 0.001",
    sprintf("Heterogeneity, P = %.3f", p)
  )
}

build_figure_3 <- function(prex_fits, cfg = CFG) {
  res <- prep_figure_3(prex_fits, cfg)
  ocs <- cfg$outcomes_prex
  cols <- unname(cfg$figure_labels$fig3_column)
  rows <- c(unname(cfg$figure_labels$fig3_row), "Pooled per infection")
  strips <- unname(cfg$figure_labels$fig3_outcome[ocs])
  res[,
    outcome := factor(strips[match(outcome, .outcome_label(ocs))], strips)
  ]
  res[,
    measure := factor(
      cols[match(measure, gsub("\n", " ", cols, fixed = TRUE))],
      cols
    )
  ]
  x <- res
  x[, y := c(6.2, 5.2, 4.4, 3.4, 2.6, 1)[match(row, rows)]]
  mk <- cfg$figure_labels$fig34_marker
  x[,
    marker := factor(
      fcase(
        row != "Pooled per infection" ,
        mk[["increment"]]             ,
        heterogeneous                 ,
        mk[["heterogeneous"]]         ,
        default = mk[["pooled"]]
      ),
      unname(mk)
    )
  ]
  band <- x[row == "Pooled per infection"]
  peq <- unique(res[, .(
    outcome,
    measure,
    txt = .fig3_p_text(p_heterogeneity)
  )])
  pin_txt <- function(e, l, u) sprintf("%.1f (%.1f to %.1f)", e, l, u)

  q <- ggplot(x)
  q <- q +
    geom_rect(
      data = band,
      aes(
        xmin = lwr_pp,
        xmax = upr_pp,
        ymin = -Inf,
        ymax = Inf
      ),
      fill = "black",
      alpha = 0.15
    )
  q <- q + geom_vline(xintercept = 0, colour = "grey40", linewidth = 0.3)
  q <- q +
    geom_hline(
      yintercept = c(5.7, 3.9, 1.7),
      colour = "grey70",
      linewidth = 0.3
    )
  q <- q +
    geom_segment(
      aes(x = lwr_pp, xend = upr_pp, y = y, yend = y, colour = measure),
      linewidth = 0.4
    )
  q <- q +
    geom_point(
      aes(x = estimate_pp, y = y, shape = marker, fill = marker),
      colour = "black",
      size = .POINT_SIZE,
      stroke = 0.6,
      show.legend = TRUE
    )
  q <- q +
    geom_label(
      data = band,
      aes(
        x = estimate_pp,
        y = 0.42,
        colour = measure,
        label = pin_txt(estimate_pp, lwr_pp, upr_pp)
      ),
      size = 2,
      show.legend = FALSE,
      fill = "white",
      label.size = 0,
      label.r = unit(0, "pt"),
      label.padding = unit(1, "pt")
    )
  q <- q +
    geom_label(
      data = peq,
      aes(x = Inf, y = 6.95, label = txt),
      hjust = 1.05,
      size = 2,
      fill = "white",
      label.size = 0,
      label.r = unit(0, "pt"),
      label.padding = unit(1, "pt")
    )
  q <- q + facet_grid(outcome ~ measure, axes = "all", axis.labels = "all_x")
  q <- q +
    scale_colour_manual(
      values = setNames(rep("black", 3L), cols),
      guide = "none"
    )
  q <- q + .fig34_marker_scales(names(mk), cfg)
  q <- q +
    scale_y_continuous(
      breaks = c(6.95, 6.2, 5.2, 4.4, 3.4, 2.6, 1),
      labels = c("Infection number", rows),
      limits = c(0.15, 7.2)
    )
  q <- q +
    labs(
      x = paste(
        "Increase in prevalence associated with that infection, compared",
        "with one fewer infection (percentage points)"
      ),
      y = NULL
    )
  q <- q + theme_nature()
  q <- q +
    theme(
      panel.grid = element_blank(),
      legend.position = "bottom",
      legend.text = element_text(size = 7),
      strip.text = element_text(face = "bold", size = 7),
      strip.clip = "off",
      strip.text.y = element_text(angle = 0, hjust = 0),
      axis.line = element_line(colour = "black", linewidth = 0.3),
      axis.ticks = element_line(colour = "black", linewidth = 0.3),
      axis.text = element_text(colour = "black"),
      axis.title = element_text(colour = "black")
    )
  q
}

write_figure_3 <- function(prex_fits, dir, cfg = CFG) {
  q <- build_figure_3(prex_fits, cfg)
  .save_fig(q, "figure_3", 42 * length(cfg$outcomes_prex), dir)
}

FIG4_CUTOFF <- 3L

prep_figure_4 <- function(prex_fits, cfg = CFG, arm = "bss_vax2p_mi") {
  cols <- cfg$figure_labels$fig3_column
  g <- CJ(cutoff = cfg$emq_cuts, item = seq_along(cfg$emq_items))
  x <- rbindlist(lapply(seq_len(nrow(g)), function(j) {
    r <- prex_fits[[sprintf(
      "prex__%s__base__f6_emq%02dc%d",
      arm,
      g$item[j],
      g$cutoff[j]
    )]]
    cbind(
      g[j],
      r$per_infection[, .(
        measure,
        estimate_pp = 100 * estimate,
        lwr_pp = 100 * lwr,
        upr_pp = 100 * upr,
        p,
        p_heterogeneity = r$equality$p[match(measure, r$equality$measure)]
      )]
    )
  }))
  x[, item_label := unname(cfg$emq_items[item])]
  x[, fdr := p.adjust(p, method = "fdr"), by = .(cutoff, measure)]
  x[, heterogeneous := p_heterogeneity < 0.05]
  x[, measure := factor(measure, names(cols))]
  setorder(x, cutoff, measure, item)
  x[,
    measure := gsub(
      "\n",
      " ",
      unname(cols[as.character(measure)]),
      fixed = TRUE
    )
  ]
  setcolorder(x, c("cutoff", "item", "item_label", "measure"))
  x[]
}

fig4_data <- function(prex_fits, cfg = CFG) {
  prep_figure_4(prex_fits, cfg)[cutoff == FIG4_CUTOFF]
}

build_figure_4 <- function(prex_fits, cfg = CFG) {
  x <- fig4_data(prex_fits, cfg)
  cols3 <- unname(cfg$figure_labels$fig3_column)
  cols <- sub("^[a-c]  ", "", cols3)
  n_items <- length(cfg$emq_items)
  x[,
    col := factor(
      cols[match(measure, gsub("\n", " ", cols3, fixed = TRUE))],
      cols
    )
  ]
  xmin <- min(0, x$lwr_pp)
  xhi <- max(0, x$upr_pp)
  xmax <- xhi + 1.1 * (xhi - xmin)
  brk <- pretty(c(xmin, xhi))
  brk <- brk[brk >= xmin & brk <= xhi]
  b <- x[col == cols[3L]]
  ord <- b[order(fdr, item), item]
  fdr_txt <- b[
    match(ord, item),
    fifelse(fdr < 0.001, "<0.001", sprintf("%.3f", fdr))
  ]
  cut_y <- b[fdr < 0.05, n_items + 1L - match(item, ord)]
  x[, y := n_items + 1L - match(item, ord)]
  x[, txt := sprintf("%.1f (%.1f to %.1f)", estimate_pp, lwr_pp, upr_pp)]
  mk <- cfg$figure_labels$fig34_marker[c("pooled", "heterogeneous")]
  x[,
    marker := factor(
      fifelse(heterogeneous, mk[["heterogeneous"]], mk[["pooled"]]),
      unname(mk)
    )
  ]
  x[, x_txt := xmax]
  q <- ggplot(x, aes(y = y))
  q <- q + geom_vline(xintercept = 0, colour = "grey40", linewidth = 0.3)
  if (length(cut_y)) {
    q <- q +
      geom_hline(
        yintercept = min(cut_y) - 0.5,
        colour = "grey60",
        linewidth = 0.3,
        linetype = "dashed"
      )
  }
  q <- q + geom_segment(aes(x = lwr_pp, xend = upr_pp, yend = y), linewidth = 0.4)
  q <- q +
    geom_point(
      aes(x = estimate_pp, shape = marker, fill = marker),
      colour = "black",
      size = .POINT_SIZE,
      stroke = 0.6,
      show.legend = TRUE
    )
  q <- q +
    geom_text(aes(x = x_txt, label = txt), colour = "black", hjust = 1, size = 2)
  q <- q + facet_wrap(~col, nrow = 1, axes = "all", axis.labels = "all_x")
  q <- q + .fig34_marker_scales(names(mk), cfg)
  q <- q +
    scale_y_continuous(
      breaks = n_items:1,
      labels = sprintf("Q%d  %s", ord, cfg$emq_items[ord]),
      expand = expansion(add = 0.6),
      sec.axis = dup_axis(name = "FDR (c)", labels = fdr_txt)
    )
  q <- q + scale_x_continuous(breaks = brk)
  q <- q + coord_cartesian(xlim = c(xmin, xmax))
  q <- q +
    labs(
      x = paste(
        "Increase in prevalence associated with each infection, compared",
        "with one fewer infection (percentage points)"
      ),
      y = NULL
    )
  q <- q + theme_nature()
  q <- q +
    theme(
      panel.grid = element_blank(),
      legend.position = "bottom",
      legend.text = element_text(size = 7),
      strip.text = element_text(face = "bold", size = 7),
      strip.clip = "off",
      axis.line = element_line(colour = "black", linewidth = 0.3),
      axis.ticks = element_line(colour = "black", linewidth = 0.3),
      axis.text = element_text(colour = "black"),
      axis.title = element_text(colour = "black"),
      panel.spacing.x = unit(4, "mm")
    )
  q
}

write_figure_4 <- function(prex_fits, dir, cfg = CFG) {
  .save_fig(build_figure_4(prex_fits, cfg), "figure_4", 115, dir)
}

.REASON_LABELS <- c(
  "Positive test at test station",
  "Positive home test",
  "Positive antibody test",
  "Infected by someone with positive test",
  "Infected during mass spread (others tested/knew)",
  "Typical symptoms during high spread",
  "Other reason",
  "Very unsure whether had COVID-19"
)

ssb_07459_by_band <- function(ssb) {
  x <- copy(ssb)
  x[,
    c_age := cut(
      age,
      breaks = c(18, 30, 40, 50, 60, 70, Inf),
      labels = c("18-29", "30-39", "40-49", "50-59", "60-69", "70+"),
      right = FALSE
    )
  ]
  x[, .(pop_cell = sum(pop)), keyby = .(c_age, gen_gender)]
}

.char_heading <- function(title, cols) {
  as.data.table(as.list(setNames(
    c(title, rep("", length(cols))),
    c("Characteristic", cols)
  )))
}

.char_block <- function(
  groups,
  var,
  title,
  levels,
  ref_name = NULL,
  ref = NULL,
  drop_empty = FALSE,
  ref_missing = NULL
) {
  vals <- lapply(groups, function(g) as.character(g[[var]]))
  cols <- c(names(groups), ref_name)
  if (drop_empty) {
    keep <- vapply(
      levels,
      function(lv) {
        any(vapply(vals, function(x) any(x == lv, na.rm = TRUE), logical(1L)))
      },
      logical(1L)
    )
    levels <- levels[keep]
  }
  rows <- list(.char_heading(title, cols))
  for (lv in levels) {
    cells <- vapply(
      vals,
      function(x) .nature_n_pct(sum(x == lv, na.rm = TRUE), sum(!is.na(x))),
      character(1L)
    )
    if (!is.null(ref_name)) {
      cells <- c(
        cells,
        if (is.null(ref) || !lv %in% names(ref)) {
          "n/a"
        } else {
          .nature_n_pct(ref[[lv]], sum(ref))
        }
      )
    }
    rows[[length(rows) + 1L]] <- as.data.table(as.list(
      setNames(c(lv, cells), c("Characteristic", cols))
    ))
  }
  miss <- vapply(vals, function(x) sum(is.na(x)), numeric(1L))
  if (any(miss > 0)) {
    cells <- c(
      .nature_int(miss),
      if (!is.null(ref_name)) {
        if (is.null(ref_missing)) "n/a" else .nature_int(ref_missing)
      }
    )
    rows[[length(rows) + 1L]] <- as.data.table(as.list(
      setNames(c("Missing", cells), c("Characteristic", cols))
    ))
  }
  rbindlist(rows)
}

.chron_levels <- function(groups) {
  v <- sort(unique(unlist(lapply(groups, function(g) g$deriv_chron_sum))))
  as.character(v[!is.na(v)])
}

build_table_1 <- function(cohorts, cfg = CFG) {
  d <- copy(cohorts$bss_vax2p_mi)
  oc <- cfg$headline_outcome
  groups <- list(
    "Overall" = d,
    "No symptoms at F6" = d[get(oc) == 0L],
    "Symptoms at F6" = d[get(oc) == 1L]
  )
  cols <- names(groups)
  n_row <- as.data.table(as.list(setNames(
    c("N", .nature_int(vapply(groups, nrow, numeric(1L)))),
    c("Characteristic", cols)
  )))
  age_row <- as.data.table(as.list(setNames(
    c(
      "Age, years",
      vapply(groups, function(g) .nature_mean_sd(g$gen_age), character(1L))
    ),
    c("Characteristic", cols)
  )))
  parts <- list(
    n_row,
    age_row,
    .char_block(groups, "c_age", "Age group, years", levels(d$c_age)),
    .char_block(groups, "gen_gender", "Sex", levels(d$gen_gender)),
    .char_block(
      groups,
      "deriv_education",
      "Education",
      levels(d$deriv_education)
    ),
    .char_block(
      groups,
      "deriv_hh_income",
      "Household income (NOK)",
      levels(d$deriv_hh_income)
    ),
    .char_block(
      groups,
      "deriv_chron_sum",
      "Number of chronic conditions",
      .chron_levels(groups)
    ),
    .char_block(
      groups,
      "f4_vax",
      "Vaccination status",
      levels(d$f4_vax),
      drop_empty = TRUE
    ),
    .char_block(
      lapply(groups, function(g) {
        data.table(reason = .REASON_LABELS[g$f5_c19_pos_reason_last])
      }),
      "reason",
      "Reasons to believe had COVID-19 (last time)*",
      .REASON_LABELS
    )
  )
  body <- rbindlist(parts)
  n_out_missing <- sum(is.na(d[[oc]]))
  notes <- c(
    "Data are n (%) or mean (SD).",
    paste(
      "Percentages are of the participants with data on that characteristic in that column;",
      "Missing gives the number without data."
    ),
    paste(
      "Symptoms at F6: one or more of fatigue, memory problems or concentration",
      "problems in the past 3 weeks, reported at F6."
    ),
    if (n_out_missing > 0L) {
      sprintf(
        "Overall includes %s participants with missing symptom status at F6.",
        .nature_int(n_out_missing)
      )
    },
    paste(
      "*Self-reported at F5, and asked only of participants who reported a previous",
      "SARS-CoV-2 infection; a response of not applicable counts as missing."
    ),
    paste(
      "The confirmed-infection sensitivity cohort requires a positive PCR or antigen test",
      "for the most recent infection reported at F5 and at F6."
    )
  )
  list(
    body = body,
    notes = notes,
    bold_rows = which(
      body$Characteristic != "N" &
        apply(body[, -1L], 1L, function(r) all(r == ""))
    )
  )
}

build_table_included_vs_excluded <- function(cohorts, cfg = CFG) {
  root <- copy(cohorts$root)
  inc_ids <- cohorts$bss_vax2p_mi$id
  groups <- list(
    "Included" = root[id %in% inc_ids],
    "Excluded" = root[!id %in% inc_ids]
  )
  ref_name <- "Norway, general population (Statistics Norway)"
  ssb <- ssb_07459_by_band(cfg$ssb_07459)
  ref_age <- ssb[, .(n = sum(pop_cell)), keyby = c_age]
  ref_age <- setNames(ref_age$n, as.character(ref_age$c_age))
  ref_sex <- ssb[, .(n = sum(pop_cell)), keyby = gen_gender]
  ref_sex <- setNames(ref_sex$n, as.character(ref_sex$gen_gender))
  cols <- c(names(groups), ref_name)
  n_row <- as.data.table(as.list(setNames(
    c(
      "N",
      .nature_int(c(vapply(groups, nrow, numeric(1L)), sum(ssb$pop_cell)))
    ),
    c("Characteristic", cols)
  )))
  parts <- list(
    n_row,
    .char_block(
      groups,
      "c_age",
      "Age group, years",
      levels(root$c_age),
      ref_name,
      ref_age
    ),
    .char_block(
      groups,
      "gen_gender",
      "Sex",
      levels(root$gen_gender),
      ref_name,
      ref_sex
    ),
    .char_block(
      groups,
      "deriv_education",
      "Education",
      levels(root$deriv_education),
      ref_name,
      cfg$ssb_08921_education,
      ref_missing = cfg$ssb_08921_education_missing
    ),
    .char_block(
      groups,
      "deriv_hh_income",
      "Household income (NOK)",
      levels(root$deriv_hh_income),
      ref_name
    ),
    .char_block(
      groups,
      "f4_vax",
      "Vaccination status",
      levels(root$f4_vax),
      ref_name
    ),
    .char_block(
      groups,
      "deriv_chron_sum",
      "Number of chronic conditions",
      .chron_levels(groups),
      ref_name
    )
  )
  body <- rbindlist(parts)
  n_inc <- nrow(groups$Included)
  n_exc <- nrow(groups$Excluded)
  notes <- c(
    "Data are n (%).",
    sprintf(
      paste(
        "Base: the root cohort, every participant in the source file aged 18 years or older",
        "with recorded sex and no recorded COVID-19 hospitalisation (n=%s). Included: the primary",
        "analysis cohort (n=%s). Excluded: the eligible participants (the root cohort) who are",
        "not in the primary analysis cohort (n=%s). Included + Excluded = %s."
      ),
      .nature_int(nrow(root)),
      .nature_int(n_inc),
      .nature_int(n_exc),
      .nature_int(n_inc + n_exc)
    ),
    paste(
      "Percentages are of the participants with data on that characteristic in that column;",
      "Missing gives the number without data."
    ),
    sprintf(
      paste(
        "Norway: adults aged 18 years or older on Jan 1, 2026, Statistics Norway table 07459",
        "(%s), for N, age and sex. Education: adults aged 20 years or older in 2025,",
        "Statistics Norway table 08921, with tertiary vocational education counted as upper",
        "secondary and unknown or no completed education as Missing. The other rows show n/a."
      ),
      "07459_20260415-150448.xlsx"
    )
  )
  list(
    body = body,
    notes = notes,
    bold_rows = which(
      body$Characteristic != "N" &
        apply(body[, -1L], 1L, function(r) all(r == ""))
    )
  )
}

build_supp_table_6 <- function(desc, cfg = CFG) {
  x <- desc$supp_table_6
  lab <- c(
    f6_symptoms_memory3w = "Memory problems",
    f6_symptoms_concentration3w = "Concentration problems",
    f6_symptoms_fatigue3w = "Fatigue"
  )
  ni <- length(cfg$emq_items)
  body <- data.table(row = sort(unique(x$row)))
  body[,
    `EMQ-13 score` := fifelse(
      row <= ni,
      sprintf("Q%d %s", row, unname(cfg$emq_items[row])),
      "Sum score"
    )
  ]
  for (oc in cfg$outcomes[-1L]) {
    y <- x[symptom == oc][order(row)]
    body[,
      (paste0(lab[[oc]], ", No")) := sprintf("%.1f (%.1f)", y$mean_no, y$sd_no)
    ]
    body[,
      (paste0(lab[[oc]], ", Yes")) := sprintf(
        "%.1f (%.1f)",
        y$mean_yes,
        y$sd_yes
      )
    ]
    body[, (paste0(lab[[oc]], ", P")) := y$p]
  }
  body[, row := NULL]
  rng <- x[,
    .(
      no = paste(.nature_int(range(n_no)), collapse = " to "),
      yes = paste(.nature_int(range(n_yes)), collapse = " to ")
    ),
    keyby = .(symptom)
  ][cfg$outcomes[-1L]]
  notes <- c(
    "Primary analysis cohort, observed values at F6 before imputation, as in Table 1.",
    "Yes: the symptom reported at F6 for the past 3 weeks. No: the symptom not reported.",
    "Data are mean (SD). P is from a Welch two-sample t-test (unequal variances) of Yes against No.",
    "Each cell uses the participants with that row's score and that symptom observed.",
    "Item scores run from 0 to 4. The sum score runs from 0 to 52 and is observed only when all 13 items are observed.",
    sprintf(
      "%s, n per group over the 14 rows: No %s, Yes %s.",
      unname(lab[rng$symptom]),
      rng$no,
      rng$yes
    )
  )
  list(body = body, notes = notes)
}

build_supp_table_7 <- function(desc, cfg = CFG) {
  x <- desc$supp_table_7
  body <- x$rows[, .(
    `Characteristic at F5` = characteristic,
    Level = level,
    `n at F5` = n,
    `n completing F6` = n_f6,
    `Completed F6 (%)` = pct,
    `Lower 95% CI (%)` = lwr_pct,
    `Upper 95% CI (%)` = upr_pct
  )]
  st <- x$steps
  notes <- c(
    "F6 response among the participants who completed F5.",
    sprintf(
      "Root cohort: %s participants, after the exclusions of the main cohort for sex, age and COVID-19 hospitalisation up to and including F6.",
      .nature_int(st$n_after[1L])
    ),
    sprintf(
      "%s: %s excluded, %s remain.",
      st$label[-1L],
      .nature_int(st$n_excluded[-1L]),
      .nature_int(st$n_after[-1L])
    ),
    "The pre-pandemic step reads the F5 first-symptom date only, because only F6 responders have an F6 date.",
    "Each row counts the participants with its own characteristic observed at F5.",
    sprintf(
      "Missing at F5, %s: %s.",
      x$missing$variable,
      .nature_int(x$missing$n_missing)
    ),
    "The 95% CIs are Wilson score intervals without continuity correction."
  )
  list(body = body, notes = notes)
}

build_ed_table_3 <- function(desc, cfg = CFG) {
  x <- desc$ed_table_3
  body <- x[, .(
    Trajectory = .arrow(trajectory),
    Wave = wave,
    Outcome = .outcome_label(outcome),
    `n in trajectory` = n_trajectory,
    n,
    `Age-sex cells (of 6)` = cells,
    `Prevalence (%)` = est_pct,
    `Lower 95% CI (%)` = lwr_pct,
    `Upper 95% CI (%)` = upr_pct
  )]
  notes <- c(
    "Complete-case cohort with two or more vaccine doses, as in Fig. 2.",
    "n counts the participants in the trajectory who completed the wave with the outcome observed.",
    "One or more symptoms: one or more of fatigue, memory problems and concentration problems.",
    "Prevalence is standardised by age group (18-29, 30-59, 60+) and sex to the Norwegian adult population, with the weights of Fig. 2.",
    "Where a trajectory lacks an age-sex cell, the weights are renormalised over the cells present, as in Fig. 2.",
    "The 95% CIs are normal approximations.",
    "F3 (November 2020) precedes almost all infections.",
    "F4 (December 2021) follows the first infection of some participants in the trajectories that start at 1 or more infections."
  )
  list(body = body, notes = notes)
}

.paf_pop_total <- function(cfg) sum(cfg$norway_pop_paf$pop_total)

.paf_pop_lookup <- function(stratum, cfg) {
  if (stratum == "Overall") {
    return(.paf_pop_total(cfg))
  }
  pp <- cfg$norway_pop_paf
  pp$pop_total[as.character(pp$c_age_paf) == stratum][1L]
}

.paf_stratum_label <- function(stratum, cfg) {
  n_fmt <- .nature_int(.paf_pop_lookup(stratum, cfg))
  if (stratum == "Overall") {
    sprintf("All ages (N=%s)", n_fmt)
  } else {
    sprintf("%s (N=%s)", stratum, n_fmt)
  }
}

.fmt_paf_pct <- function(e, lwr, upr) {
  if (!is.finite(e)) {
    return("--")
  }
  if (!is.finite(lwr) || !is.finite(upr)) {
    return(sprintf("%.1f%% (%s)", 100 * e, .nature_interval("NA", "NA")))
  }
  sprintf(
    "%.1f%% (%s)",
    100 * e,
    .nature_interval(sprintf("%.1f", 100 * lwr), sprintf("%.1f", 100 * upr))
  )
}

.fmt_paf_rate <- function(e, lwr, upr) {
  if (!is.finite(e)) {
    return("--")
  }
  if (!is.finite(lwr) || !is.finite(upr)) {
    return(sprintf("%.1f%% (%s)", 100 * e, .nature_interval("NA", "NA")))
  }
  sprintf(
    "%.1f%% (%s)",
    100 * e,
    .nature_interval(sprintf("%.1f", 100 * lwr), sprintf("%.1f", 100 * upr))
  )
}

.fmt_paf_n <- function(e, lwr, upr, pop_n) {
  if (!is.finite(e) || !is.finite(pop_n)) {
    return("--")
  }
  fmt <- function(x) .nature_int(x * pop_n)
  if (!is.finite(lwr) || !is.finite(upr)) {
    return(sprintf("%s (%s)", fmt(e), .nature_interval("NA", "NA")))
  }
  sprintf("%s (%s)", fmt(e), .nature_interval(fmt(lwr), fmt(upr)))
}

.paf_stratum_estimates <- function(paf_pooled, cfg) {
  out <- copy(paf_pooled)
  out[,
    pop_report := vapply(
      stratum,
      function(s) .paf_pop_lookup(s, cfg),
      numeric(1L)
    )
  ]
  rel <- abs(out$pop_n - out$pop_report) / out$pop_report
  ok <- is.finite(rel) & rel <= 1e-6
  if (!all(ok)) {
    bad <- unique(out[!ok, .(stratum, pop_n, pop_report)])
    stop(
      sprintf(
        ".paf_stratum_estimates: sum(w) does not match the reported population (tolerance 1e-6 relative). %s",
        paste(
          sprintf(
            "Stratum %s: sum(w) = %.1f, reported = %.1f.",
            bad$stratum,
            bad$pop_n,
            bad$pop_report
          ),
          collapse = " "
        )
      ),
      call. = FALSE
    )
  }
  out[, .(stratum, quantity, est, se, lwr, upr, pop_n = pop_report)]
}

.paf_cell <- function(est, st, block, measure) {
  qn <- paste0(if (block == "n") "ap" else block, "_", measure)
  e <- est[stratum == st & quantity == qn]
  switch(
    block,
    paf = .fmt_paf_pct(e$est, e$lwr, e$upr),
    ap = .fmt_paf_rate(e$est, e$lwr, e$upr),
    n = .fmt_paf_n(e$est, e$lwr, e$upr, e$pop_n)
  )
}

build_table_2 <- function(fit_results, cfg = CFG) {
  lab <- cfg$figure_labels
  ocs <- cfg$outcomes_paf
  est <- lapply(setNames(nm = ocs), function(oc) {
    .paf_stratum_estimates(
      fit_results[[sprintf("fit__bss_vax2p_mi__%s", oc)]]$paf_pooled,
      cfg
    )
  })
  rows <- list()
  for (b in names(lab$paf_block)) {
    hdr <- data.table(Measure = lab$paf_block[[b]])
    for (oc in ocs) {
      hdr[[.outcome_label(oc)]] <- ""
    }
    row_set <- list(hdr)
    for (m in names(lab$paf_measure)) {
      row <- data.table(Measure = lab$paf_measure[[m]])
      for (oc in ocs) {
        row[[.outcome_label(oc)]] <- .paf_cell(est[[oc]], "Overall", b, m)
      }
      row_set[[length(row_set) + 1L]] <- row
    }
    rows <- c(rows, row_set)
  }
  body <- rbindlist(rows)
  notes <- c(
    paste(
      "Rows: the F4 responders with no infection at F4 and an observed F4 and",
      "F6 outcome, in the primary cohort. Each outcome has its own rows."
    ),
    paste(
      "Two linear probability models on the same rows: the main model fits",
      "the F6 outcome, and the negative control model fits the F4 outcome."
    ),
    paste(
      "The exposure of both is the number of infections at F6 (0, 1, 2, 3+).",
      "Both adjust for age group, sex, education, household income, number of",
      "chronic diseases and calendar year of F6."
    ),
    paste(
      "An infection after F4 cannot cause an F4 symptom, so the negative",
      "control estimates the bias of the main estimate."
    ),
    sprintf(
      paste(
        "Age-sex standardized to the Norwegian adult population of 1 January",
        "2026 (Statistics Norway table 07459, %s adults)."
      ),
      .nature_int(.paf_pop_total(cfg))
    ),
    paste(
      "The attributable fraction of the difference is the difference in",
      "attributable share divided by the main prevalence."
    )
  )
  list(
    body = body,
    notes = notes,
    bold_rows = which(body$Measure %in% lab$paf_block)
  )
}

build_supp_table_4 <- function(prex_fits, cfg = CFG) {
  arms <- cfg$prex_pairs
  pp_ci <- function(x) {
    sprintf(
      "%.1f (%s)",
      100 * x$estimate,
      .nature_interval(
        sprintf("%.1f", 100 * x$lwr),
        sprintf("%.1f", 100 * x$upr)
      )
    )
  }
  rbindlist(lapply(seq_len(nrow(arms)), function(i) {
    rbindlist(lapply(cfg$outcomes_prex, function(oc) {
      r <- prex_fits[[sprintf(
        "prex__%s__%s__%s",
        arms$arm[i],
        arms$spec[i],
        oc
      )]]
      x <- rbind(
        r$increments,
        r$per_infection[, .(
          measure,
          increment = "Pooled per infection",
          estimate,
          se,
          df,
          lwr,
          upr,
          p
        )]
      )
      eq <- r$equality
      rows <- unique(x$increment)
      out <- data.table(
        Cohort = cfg$figure_labels$arm[[arms$arm[i]]],
        Specification = cfg$figure_labels$prex_spec[[arms$spec[i]]],
        Outcome = .outcome_label(oc),
        Increment = .arrow(rows),
        `Main estimate (pp, 95% CI)` = pp_ci(x[measure == "main"]),
        d = pp_ci(x[measure == "d"]),
        bound = pp_ci(x[measure == "bound"]),
        `P (bound)` = vapply(x[measure == "bound"]$p, .fmt_pval, character(1L)),
        `P for heterogeneity (main)` = ifelse(
          rows == "Pooled per infection",
          .fmt_pval(eq[measure == "main"]$p),
          ""
        ),
        `P for heterogeneity (negative control)` = ifelse(
          rows == "Pooled per infection",
          .fmt_pval(eq[measure == "d"]$p),
          ""
        ),
        `P for heterogeneity (bound)` = ifelse(
          rows == "Pooled per infection",
          .fmt_pval(eq[measure == "bound"]$p),
          ""
        )
      )
      setnames(
        out,
        c("d", "bound"),
        paste(cfg$figure_labels$prex_measure[c("d", "bound")], "(pp, 95% CI)")
      )
    }))
  }))
}

build_supp_table_5 <- function(prex_fits, cfg = CFG) {
  cols <- cfg$figure_labels$fig3_column
  lab <- cfg$figure_labels$prex_measure
  het <- c(main = "main", d = "negative control", bound = "bound")
  arms <- cfg$prex_pairs$arm[cfg$prex_pairs$spec == "base"]
  rbindlist(lapply(arms, function(a) {
    x <- prep_figure_4(prex_fits, cfg, a)
    x[, m := names(cols)[match(measure, gsub("\n", " ", cols, fixed = TRUE))]]
    b <- x[m == "bound"]
    setorder(b, cutoff, item)
    retval <- b[, .(
      Cohort = cfg$figure_labels$arm[[a]],
      Item = sprintf("Q%d %s", item, item_label),
      `Cut-off` = cutoff
    )]
    for (k in names(lab)) {
      y <- x[m == k][b[, .(cutoff, item)], on = .(cutoff, item)]
      retval[, paste(lab[[k]], "(pp)") := y$estimate_pp]
      retval[, paste0(lab[[k]], ", lower 95% CI (pp)") := y$lwr_pp]
      retval[, paste0(lab[[k]], ", upper 95% CI (pp)") := y$upr_pp]
    }
    for (k in names(het)) {
      y <- x[m == k][b[, .(cutoff, item)], on = .(cutoff, item)]
      retval[,
        sprintf("P for heterogeneity (%s)", het[[k]]) := y$p_heterogeneity
      ]
    }
    retval[, `FDR (bound)` := b$fdr]
    retval
  }))
}

build_ed_table_2 <- function(fit_results, cfg = CFG) {
  ocs <- cfg$outcomes_paf
  all_arm_labels <- c(cfg$arms, cfg$paf_sensitivity_arms)
  est <- lapply(setNames(nm = names(all_arm_labels)), function(arm_id) {
    lapply(setNames(nm = ocs), function(oc) {
      .paf_stratum_estimates(
        fit_results[[sprintf("fit__%s__%s", arm_id, oc)]]$paf_pooled,
        cfg
      )
    })
  })
  list(
    ED_Table_2 = list(
      body = .ed_table_2_all_ages(est, all_arm_labels, cfg),
      notes = c(
        paste(
          "All ages. In each column, the rows are the F4 responders with no",
          "infection at F4 and an observed F4 and F6 outcome, in that cohort."
        ),
        "The two models and the standardization are those of Table 2.",
        paste(
          "F4 reference: the complete-case cohort with the F6 outcome of the",
          "never-infected participants replaced by their F4 outcome."
        )
      )
    ),
    ED_Table_2_by_age = list(
      body = .ed_table_2_by_age(est[["bss_vax2p_mi"]], cfg),
      notes = c(
        paste(
          "Primary cohort. Each age group is age-sex standardized to its own",
          "Norwegian population."
        ),
        paste(
          "The age-group attributable fractions of the cognitive outcomes,",
          "memory and concentration, are unstable."
        )
      )
    )
  )
}

.ed_table_2_all_ages <- function(est, all_arm_labels, cfg = CFG) {
  lab <- cfg$figure_labels
  g <- CJ(
    oc = cfg$outcomes_paf,
    b = names(lab$paf_block),
    m = names(lab$paf_measure),
    sorted = FALSE
  )
  rbindlist(lapply(seq_len(nrow(g)), function(i) {
    oc <- g$oc[i]
    row <- data.table(
      Outcome = .outcome_label(oc),
      Estimate = lab$paf_block[[g$b[i]]],
      Measure = lab$paf_measure[[g$m[i]]]
    )
    for (arm_id in names(all_arm_labels)) {
      row[[all_arm_labels[[arm_id]]]] <- .paf_cell(
        est[[arm_id]][[oc]],
        "Overall",
        g$b[i],
        g$m[i]
      )
    }
    row
  }))
}

.ed_table_2_by_age <- function(est_mi, cfg = CFG) {
  lab <- cfg$figure_labels
  g <- CJ(
    b = names(lab$paf_block),
    m = c("main", "diff"),
    s = levels(cfg$norway_pop_paf$c_age_paf),
    sorted = FALSE
  )
  rbindlist(lapply(seq_len(nrow(g)), function(i) {
    row <- data.table(
      Estimate = lab$paf_block[[g$b[i]]],
      Measure = lab$paf_measure[[g$m[i]]],
      `Age group` = .paf_stratum_label(g$s[i], cfg)
    )
    for (oc in cfg$outcomes_paf) {
      row[[.outcome_label(oc)]] <- .paf_cell(est_mi[[oc]], g$s[i], g$b[i], g$m[i])
    }
    row
  }))
}

build_tab_mice_diag <- function(md, cfg = CFG) {
  cm <- md$chainMean
  cv <- md$chainVar
  psrf <- gelman_rubin_rhat(cm, cv)
  n_iter <- dim(cm)[2L]
  vars <- dimnames(cm)[[1L]]
  vars <- vars[vapply(vars, function(v) !all(is.na(cm[v, n_iter, ])), logical(1L))]
  one <- rbindlist(lapply(vars, function(v) {
    final_means <- cm[v, n_iter, ]
    data.table(
      variable = v,
      m = dim(cm)[3L],
      maxit = n_iter,
      chainMean_terminal_mean = mean(final_means, na.rm = TRUE),
      chainVar_terminal_mean = mean(cv[v, n_iter, ], na.rm = TRUE),
      between_var = if (length(final_means) > 1L) {
        var(final_means, na.rm = TRUE)
      } else {
        NA_real_
      },
      rhat = psrf$rhat[match(v, psrf$variable)]
    )
  }))
  rbindlist(lapply(cfg$outcomes_contrast, function(oc) {
    cbind(outcome = .outcome_label(oc), one)
  }))
}

table_sheets <- function(res, fit_results, prex_fits, cfg = CFG) {
  cohorts <- res$tables_input
  ed2 <- build_ed_table_2(fit_results, cfg)
  sheets <- list(
    table_1 = build_table_1(cohorts, cfg),
    table_2 = build_table_2(fit_results, cfg),
    ed_table_1 = build_table_included_vs_excluded(cohorts, cfg),
    ed_table_2 = list(blocks = unname(ed2)),
    ed_table_3 = build_ed_table_3(res$descriptive, cfg),
    supp_table_4 = build_supp_table_4(prex_fits, cfg),
    supp_table_5 = build_supp_table_5(prex_fits, cfg),
    supp_table_6 = build_supp_table_6(res$descriptive, cfg),
    supp_table_7 = build_supp_table_7(res$descriptive, cfg)
  )
  names(sheets) <- .DISPLAY_FILES[names(sheets)]
  sheets
}

write_tables_xlsx <- function(sheets, md, trace, dir, cfg = CFG) {
  .write_sheets_xlsx(sheets, file.path(dir, .DISPLAY_FILES[["tables"]]))
  .write_sheets_xlsx(
    list(
      Diagnostic_MICE_rhat = build_tab_mice_diag(md, cfg),
      Diagnostic_MICE_trace = trace
    ),
    file.path(dir, .DISPLAY_FILES[["diagnostic_mice_rhat"]])
  )
}

.write_sheets_xlsx <- function(sheets, out_path) {
  wb <- openxlsx::createWorkbook()
  for (sheet_name in names(sheets)) {
    sheet <- sheets[[sheet_name]]
    openxlsx::addWorksheet(wb, sheet_name)
    parts <- if (.is_parts(sheet) && !is.null(sheet$blocks)) {
      sheet$blocks
    } else {
      list(sheet)
    }
    row <- 1L
    for (b in parts) {
      row <- .write_block(wb, sheet_name, b, row) + 2L
    }
  }
  openxlsx::saveWorkbook(wb, out_path, overwrite = TRUE)
  out_path
}

.is_parts <- function(sheet) is.list(sheet) && !is.data.frame(sheet)

.write_block <- function(wb, sheet_name, sheet, start) {
  is_parts <- .is_parts(sheet) && !is.null(sheet$body)
  body_df <- as.data.frame(if (is_parts) sheet$body else sheet)
  openxlsx::writeData(wb, sheet_name, body_df, startRow = start, colNames = TRUE)
  last <- start + nrow(body_df)
  if (!is_parts) {
    return(last)
  }
  bold <- openxlsx::createStyle(textDecoration = "bold")
  openxlsx::addStyle(
    wb,
    sheet_name,
    bold,
    rows = start,
    cols = seq_len(ncol(body_df)),
    gridExpand = TRUE
  )
  if (length(sheet$bold_rows)) {
    openxlsx::addStyle(
      wb,
      sheet_name,
      bold,
      rows = sheet$bold_rows + start,
      cols = 1L
    )
  }
  if (length(sheet$notes)) {
    openxlsx::writeData(
      wb,
      sheet_name,
      data.frame(note = sheet$notes),
      startRow = last + 2L,
      colNames = FALSE
    )
    last <- last + 1L + length(sheet$notes)
  }
  last
}

COLOR_RED <- "#C0392B"
PAL_F6 <- c(
  "1 infection" = "#FC9272",
  "2 infections" = "#DE2D26",
  "3+ infections" = "#67000D"
)
PAL_EXPOSURE <- c(
  "0" = "#D9D9D9",
  "1" = "#FC9272",
  "2" = "#DE2D26",
  "3+" = "#67000D"
)
PAL_ATTR <- c(
  "Not attributable to COVID-19" = "#BDBDBD",
  "Negative control" = "#6BAED6",
  "Attributable to COVID-19" = "#C0392B"
)
LTY_F6_LONG <- c(
  "1 infection" = "solid",
  "2 infections" = "dashed",
  "3+ infections" = "dotted"
)

.panel_title <- function(letter, text) paste0(letter, "  ", text)

.title_tag <- function(text) {
  if (is.null(text)) {
    return(NULL)
  }
  list(
    labs(tag = text),
    theme(
      plot.tag = element_text(face = "bold", size = 7, hjust = 0),
      plot.tag.position = "top",
      plot.tag.location = "margin"
    )
  )
}

.FIG_WIDTH_MM <- 180
.POINT_SIZE <- 1.3
.arrow <- function(x) gsub("->", "\u2192", x, fixed = TRUE)
theme_nature <- function(base_size = 7) {
  theme_bw(base_size) +
    theme(
      panel.border = element_blank(),
      axis.line = element_line(colour = "black", linewidth = 0.3),
      axis.ticks = element_line(colour = "black", linewidth = 0.3),
      axis.text = element_text(colour = "black"),
      axis.title = element_text(colour = "black"),
      strip.background = element_rect(fill = "grey92", colour = NA),
      plot.title = element_text(face = "bold", size = base_size)
    )
}
.save_fig <- function(plot, key, height_mm, dir, width_mm = .FIG_WIDTH_MM) {
  out <- file.path(dir, .DISPLAY_FILES[[key]])
  if (inherits(plot, "gg")) {
    plot <- pbn::stamp_fake(plot)
  }
  ggsave(
    out,
    plot = plot,
    width = width_mm,
    height = height_mm,
    units = "mm",
    device = grDevices::cairo_pdf
  )
  invisible(out)
}

.pretty_limits <- function(x) range(pretty(x))
.pretty_breaks <- function(x) pretty(x)

.nature_axis <- function(x) {
  out <- format(x, big.mark = ",", trim = TRUE, scientific = FALSE)
  out[is.na(x)] <- NA_character_
  out
}

.nature_interval <- function(lo, hi) {
  neg <- startsWith(lo, "-") | startsWith(hi, "-")
  paste0(lo, ifelse(neg, " to ", "\u2013"), hi)
}

.fmt_pval <- function(p) {
  if (is.na(p)) {
    return("P = n/a")
  }
  if (p < 0.001) {
    return("P < 0.001")
  }
  paste0("P = ", formatC(signif(p, 2), digits = 2, format = "fg", flag = "#"))
}

.nature_int <- function(x) {
  r <- round(x)
  out <- formatC(r, format = "d", big.mark = ",")
  out[is.na(r)] <- NA_character_
  out
}

.nature_pct <- function(p) {
  out <- ifelse(
    round(p, 1) >= 10,
    sprintf("%.0f%%", p),
    sprintf("%.1f%%", p)
  )
  out[p > 0 & p < 0.1] <- "<0.1%"
  out[p == 0] <- "0%"
  out
}

.nature_n_pct <- function(n, base) {
  ifelse(
    base > 0,
    paste0(.nature_int(n), " (", .nature_pct(100 * n / base), ")"),
    .nature_int(n)
  )
}

.nature_mean_sd <- function(x) {
  x <- x[!is.na(x)]
  if (!length(x)) {
    return("n/a")
  }
  sprintf("%.1f (%.1f)", mean(x), stats::sd(x))
}

FIG1_EXTERNAL <- "fig_1_flowchart_external.txt"

make_output <- function(results, dir) {
  fr <- v69_fit_results(results)
  pf <- v69_prex_fits(results)
  cohorts <- results$tables_input
  md <- results$mice_diagnostics

  write_figure_2(results$fig2, dir)
  write_figure_3(pf, dir)
  write_figure_4(pf, dir)
  write_ed_fig_5_all_outcomes(fr, dir)
  write_supplement_by_arm_1yr(fr, dir)
  build_fig_form_dates_and_tlast(cohorts, dir)
  build_fig_attribution(fr, cohorts, dir)
  write_fig_waning_works(fr, results$waning_assumption, dir)
  build_fig_f5adjust_check(fr, dir)
  build_supp_fig_2(fr, dir)
  build_mice_trace_diagnostic(md, dir)
  writeLines(
    paste(
      "Figure 1 is the flow chart of the exclusions, drawn outside the",
      "output function. Its numbers are the sheet fig_1_exclusions of",
      "data_behind_figures.xlsx."
    ),
    file.path(dir, FIG1_EXTERNAL)
  )

  sheets <- data_sheets(results, fr, pf)
  write_data_xlsx(sheets, dir)
  write_tables_xlsx(
    table_sheets(results, fr, pf),
    md,
    sheets$Diagnostic_MICE_trace,
    dir
  )
}
prep_descriptive_tables <- function(cohorts, cfg = CFG) {
  list(
    supp_table_6 = prep_supp_table_6(cohorts, cfg),
    supp_table_7 = prep_supp_table_7(cohorts, cfg),
    ed_table_3 = prep_ed_table_3(cohorts, cfg)
  )
}

prep_supp_table_6 <- function(cohorts, cfg = CFG) {
  d <- cohorts$bss_vax2p_mi
  items <- sprintf("f6_emqscore%02d", seq_along(cfg$emq_items))
  s <- as.matrix(d[, ..items])
  s <- cbind(s, rowSums(s))
  rbindlist(lapply(cfg$outcomes[-1L], function(oc) {
    g <- d[[oc]]
    rbindlist(lapply(seq_len(ncol(s)), function(i) {
      no <- s[which(g == 0L & !is.na(s[, i])), i]
      yes <- s[which(g == 1L & !is.na(s[, i])), i]
      data.table(
        symptom = oc,
        row = i,
        n_no = length(no),
        mean_no = mean(no),
        sd_no = stats::sd(no),
        n_yes = length(yes),
        mean_yes = mean(yes),
        sd_yes = stats::sd(yes),
        p = stats::t.test(yes, no, var.equal = FALSE)$p.value
      )
    }))
  }))
}

prep_supp_table_7 <- function(cohorts, cfg = CFG) {
  d <- cohorts$root
  rules <- c(
    "Did not complete F5" = "is.na(f5_form_created)",
    "< 2 vaccine doses or missing vaccination data at F4" = "is.na(f4_vax) | !(f4_vax %in% c('2 doses', '3 or more doses'))",
    "First-symptom date before February 15, 2020, at F5" = "!is.na(f5_isaric_flw_first_sym_dat) & f5_isaric_flw_first_sym_dat < as.Date('2020-02-15')"
  )
  steps <- data.table(
    label = "Root cohort",
    n_excluded = NA_integer_,
    n_after = nrow(d)
  )
  for (k in names(rules)) {
    hit <- d[, eval(str2lang(rules[[k]]))]
    hit[is.na(hit)] <- FALSE
    d <- d[!hit]
    steps <- rbind(
      steps,
      data.table(label = k, n_excluded = sum(hit), n_after = nrow(d))
    )
  }
  f6 <- !is.na(d$f6_form_created)
  yn <- function(v) fifelse(v == 1L, "Yes", "No")
  inf <- fcase(
    d$f5_c19_diag_times == "0"            , "0"         ,
    d$f5_c19_diag_times == "1"            , "1"         ,
    d$f5_c19_diag_times %in% c("2", "3+") , "2 or more"
  )
  vars <- c(
    setNames(
      lapply(sub("^f6_", "f5_", cfg$outcomes), function(k) yn(d[[k]])),
      .outcome_label(cfg$outcomes)
    ),
    list(`Infections reported` = inf)
  )
  levs <- c(
    rep(list(c("Yes", "No")), length(cfg$outcomes)),
    list(c("0", "1", "2 or more"))
  )
  count_row <- function(characteristic, level, by) {
    by <- by & !is.na(by)
    data.table(characteristic, level, n = sum(by), n_f6 = sum(by & f6))
  }
  comb <- vars[[.outcome_label(cfg$headline_outcome)]]
  rows <- rbindlist(c(
    list(count_row("All", "", rep(TRUE, nrow(d)))),
    unlist(
      lapply(seq_along(vars), function(j) {
        lapply(levs[[j]], function(lv) {
          count_row(names(vars)[j], lv, vars[[j]] == lv)
        })
      }),
      recursive = FALSE
    ),
    unlist(
      lapply(levs[[length(levs)]], function(il) {
        lapply(c("Yes", "No"), function(sl) {
          count_row(
            sprintf(
              "%s, infections reported: %s",
              .outcome_label(cfg$headline_outcome),
              il
            ),
            sl,
            inf == il & comb == sl
          )
        })
      }),
      recursive = FALSE
    )
  ))
  z <- stats::qnorm(0.975)
  rows[, p := n_f6 / n]
  rows[, `:=`(
    pct = 100 * p,
    lwr_pct = 100 *
      ((p + z^2 / (2 * n)) - z * sqrt(p * (1 - p) / n + z^2 / (4 * n^2))) /
      (1 + z^2 / n),
    upr_pct = 100 *
      ((p + z^2 / (2 * n)) + z * sqrt(p * (1 - p) / n + z^2 / (4 * n^2))) /
      (1 + z^2 / n)
  )]
  rows[, p := NULL]
  missing <- data.table(
    variable = c(
      tolower(names(vars)),
      sprintf(
        "%s or infections reported (the rows by infections reported)",
        tolower(.outcome_label(cfg$headline_outcome))
      )
    ),
    n_missing = c(
      vapply(vars, function(v) sum(is.na(v)), integer(1L)),
      sum(is.na(comb) | is.na(inf))
    )
  )
  list(rows = rows[], steps = steps[], missing = missing[])
}

prep_ed_table_3 <- function(cohorts, cfg = CFG) {
  d <- cohorts$bss_vax2p_cc
  std_w <- .norway_agesex_weights(cfg)
  waves <- c(F3 = "f3", F4 = "f4")
  rbindlist(lapply(names(waves), function(wv) {
    w <- waves[[wv]]
    cols <- paste0(
      w,
      "_symptoms_",
      c("fatigue3w", "memory3w", "concentration3w")
    )
    ok <- complete.cases(d[, ..cols])
    comb <- rep(NA_integer_, nrow(d))
    comb[ok] <- as.integer(rowSums(d[ok, ..cols] == 1L) >= 1L)
    fc <- d[[paste0(w, "_form_created")]]
    rbindlist(lapply(cfg$cov_levels, function(lv) {
      rbindlist(lapply(cfg$outcomes, function(oc) {
        vec <- if (oc == cfg$headline_outcome) {
          comb
        } else {
          d[[sub("^f6_", paste0(w, "_"), oc)]]
        }
        keep <- d$covinteraction == lv & !is.na(fc)
        r <- .fig2_std_prev(vec, keep, d$c_age_paf, d$gen_gender, std_w)
        used <- keep & !is.na(vec) & !is.na(d$c_age_paf) & !is.na(d$gen_gender)
        data.table(
          trajectory = lv,
          wave = wv,
          outcome = oc,
          n_trajectory = sum(d$covinteraction == lv),
          n = r$n,
          cells = uniqueN(d[used, .(c_age_paf, gen_gender)]),
          est_pct = 100 * r$est,
          lwr_pct = 100 * (r$est - 1.96 * r$se),
          upr_pct = 100 * (r$est + 1.96 * r$se)
        )
      }))
    }))
  }))
}
.FIG2_OUTCOMES <- c(
  "One or more symptoms" = "combined3w",
  "Memory" = "memory3w",
  "Concentration" = "concentration3w",
  "Fatigue" = "fatigue3w"
)
.FIG2_GRP <- c("Never reported COVID-19", "Has reported COVID-19")

.agesex_std <- function(
  cell_dt,
  value_col,
  weight_dt,
  by = c("c_age_paf", "gen_gender")
) {
  merged <- merge(
    cell_dt,
    weight_dt,
    by = by,
    all = FALSE
  )
  w_tot <- sum(merged$wt)
  if (!is.finite(w_tot) || w_tot <= 0) {
    return(NA_real_)
  }
  w_all <- sum(weight_dt$wt)
  if (is.finite(w_all) && w_all > w_tot * (1 + 1e-9)) {
    warning(sprintf(
      ".agesex_std: %.1f%% of the standard population uncovered by the data; renormalising over the rest.",
      100 * (w_all - w_tot) / w_all
    ))
  }
  sum(merged[[value_col]] * merged$wt) / w_tot
}

.norway_agesex_weights <- function(cfg = CFG) {
  w <- copy(cfg$norway_pop_full)
  w[,
    c_age_paf := factor(
      fcase(
        c_age == "18-29"                        , "18-29" ,
        c_age %in% c("30-39", "40-49", "50-59") , "30-59" ,
        c_age %in% c("60-69", "70+")            , "60+"
      ),
      levels = c("18-29", "30-59", "60+")
    )
  ]
  w[, .(wt = sum(pop_cell)), by = .(c_age_paf, gen_gender)]
}

prep_exposure_dist <- function(cohort_dt, cfg = CFG) {
  d <- add_cov_taxonomy(copy(cohort_dt))
  lv <- c("0", "1", "2", "3+")
  wcol <- c(f3 = "f3_count", f4 = "f4_count", f5 = "f5_count", f6 = "f6_count")
  weights <- .norway_agesex_weights(cfg)
  rbindlist(lapply(names(wcol), function(w) {
    cc <- wcol[[w]]
    if (!cc %in% names(d)) {
      return(NULL)
    }
    dd <- d[!is.na(get(cc)) & !is.na(c_age_paf) & !is.na(gen_gender)]
    if (!nrow(dd)) {
      return(NULL)
    }
    dd[, cnt := factor(as.character(get(cc)), levels = lv)]
    cells <- dd[, .(n = .N), by = .(cnt, c_age_paf, gen_gender)]
    totals <- dd[, .(n_total = .N), by = .(c_age_paf, gen_gender)]
    grid <- CJ(
      cnt = factor(lv, levels = lv),
      c_age_paf = unique(totals$c_age_paf),
      gen_gender = unique(totals$gen_gender)
    )
    cells <- merge(
      grid,
      cells,
      by = c("cnt", "c_age_paf", "gen_gender"),
      all.x = TRUE
    )
    cells[is.na(n), n := 0L]
    cells <- merge(cells, totals, by = c("c_age_paf", "gen_gender"))
    cells[, frac := n / n_total]
    fr <- cells[, .(frac = .agesex_std(.SD, "frac", weights)), by = cnt]
    fr[, wave := w]
    fr[]
  }))
}

.fig2_std_prev <- function(vec, keep, c_age_paf, gen_gender, std_w) {
  d0 <- data.table(
    y = as.integer(vec)[keep],
    c_age_paf = c_age_paf[keep],
    gen_gender = gen_gender[keep]
  )
  d0 <- d0[!is.na(y) & !is.na(c_age_paf) & !is.na(gen_gender)]
  if (!nrow(d0)) {
    return(list(est = NA_real_, se = NA_real_, n = 0L))
  }
  cells <- d0[, .(p = mean(y == 1L), nk = .N), by = .(c_age_paf, gen_gender)]
  m <- merge(cells, std_w, by = c("c_age_paf", "gen_gender"))
  W <- sum(m$wt)
  est <- sum(m$wt * m$p) / W
  se <- sqrt(sum(m$wt^2 * m$p * (1 - m$p) / m$nk) / W^2)
  list(est = est, se = se, n = nrow(d0))
}

prep_figure_2 <- function(cohorts, cfg = CFG) {
  WAVES <- c("f3", "f4", "f5", "f6")
  d <- copy(cohorts$bss_vax2p_cc)
  d <- d[!is.na(covinteraction)]
  grp <- fifelse(as.character(d$covinteraction) == "0->0", "never", "ever")
  std_w <- .norway_agesex_weights(cfg)

  wave_vec <- function(w, suffix) {
    if (suffix == "combined3w") {
      cols <- paste0(
        w,
        "_symptoms_",
        c("fatigue3w", "memory3w", "concentration3w")
      )
      ok <- complete.cases(d[, ..cols])
      v <- rep(NA_integer_, nrow(d))
      v[ok] <- as.integer(rowSums(d[ok, ..cols] == 1L) >= 1L)
      v
    } else {
      as.integer(d[[paste0(w, "_symptoms_", suffix)]])
    }
  }

  res <- rbindlist(lapply(names(.FIG2_OUTCOMES), function(nm) {
    rbindlist(lapply(WAVES, function(w) {
      vec <- wave_vec(w, .FIG2_OUTCOMES[[nm]])
      fc <- d[[paste0(w, "_form_created")]]
      dmed <- as.Date(
        stats::median(as.integer(fc[!is.na(fc)])),
        origin = "1970-01-01"
      )
      nv <- .fig2_std_prev(
        vec,
        grp == "never" & !is.na(fc),
        d$c_age_paf,
        d$gen_gender,
        std_w
      )
      ev <- .fig2_std_prev(
        vec,
        grp == "ever" & !is.na(fc),
        d$c_age_paf,
        d$gen_gender,
        std_w
      )
      data.table(
        outcome = nm,
        wave = toupper(w),
        d_med = dmed,
        never_est = nv$est,
        never_se = nv$se,
        never_n = nv$n,
        ever_est = ev$est,
        ever_se = ev$se,
        ever_n = ev$n
      )
    }))
  }))
  res[, outcome := factor(outcome, levels = names(.FIG2_OUTCOMES))]

  prevalence <- rbind(
    res[, .(
      outcome,
      wave,
      d_med,
      group = .FIG2_GRP[1],
      prevalence_pct = 100 * never_est,
      lo_pct = 100 * pmax(0, never_est - 1.96 * never_se),
      hi_pct = 100 * (never_est + 1.96 * never_se),
      n = never_n
    )],
    res[, .(
      outcome,
      wave,
      d_med,
      group = .FIG2_GRP[2],
      prevalence_pct = 100 * ever_est,
      lo_pct = 100 * pmax(0, ever_est - 1.96 * ever_se),
      hi_pct = 100 * (ever_est + 1.96 * ever_se),
      n = ever_n
    )]
  )
  prevalence[, group := factor(group, levels = .FIG2_GRP)]
  setorder(prevalence, outcome, group, d_med)

  difference <- res[, .(
    outcome,
    wave,
    d_med,
    difference_pp = 100 * (ever_est - never_est),
    se_pp = 100 * sqrt(ever_se^2 + never_se^2)
  )]
  difference[, `:=`(
    lo_pp = difference_pp - 1.96 * se_pp,
    hi_pp = difference_pp + 1.96 * se_pp
  )]
  setorder(difference, outcome, d_med)

  wave_dates <- res[, .(d_med = d_med[1L]), keyby = wave]
  wave_dates[, wave := tolower(as.character(wave))]
  exposure <- merge(prep_exposure_dist(d, cfg), wave_dates, by = "wave")
  exposure[, share_pct := 100 * frac]
  setorder(exposure, wave, cnt)

  list(
    prevalence = prevalence[],
    difference = difference[],
    exposure = exposure[, .(wave, count = cnt, share_pct, d_med)],
    wave_dates = wave_dates,
    cohort = d,
    n_cohort = nrow(d)
  )
}

need <- function(ok, msg) {
  if (!isTRUE(ok)) {
    stop(msg, call. = FALSE)
  }
}

gelman_rubin_rhat <- function(chain_mean, chain_var) {
  need(
    length(dim(chain_mean)) == 3L,
    "gelman_rubin_rhat: chain_mean MUST be an array of [variable, iteration, chain]."
  )
  need(
    is.null(chain_var) || identical(dim(chain_var), dim(chain_mean)),
    "gelman_rubin_rhat: chain_var MUST be NULL or hold the dimensions of chain_mean."
  )
  dims <- dim(chain_mean)
  variables <- dimnames(chain_mean)[[1L]]
  if (is.null(variables)) {
    variables <- paste0("V", seq_len(dims[1L]))
  }
  slice <- function(arr, i) {
    matrix(arr[i, , , drop = FALSE], nrow = dims[2L], ncol = dims[3L])
  }
  rows <- lapply(seq_len(dims[1L]), function(i) {
    on_mean <- psrf(slice(chain_mean, i))
    on_sd <- if (is.null(chain_var)) NA_real_ else psrf_sd(slice(chain_var, i))
    data.frame(
      variable = variables[i],
      n_iter = dims[2L],
      n_chain = dims[3L],
      W = on_mean[["W"]],
      B = on_mean[["B"]],
      var_plus = on_mean[["var_plus"]],
      rhat = on_mean[["rhat"]],
      rhat_sd = on_sd,
      stringsAsFactors = FALSE
    )
  })
  out <- do.call(rbind, rows)
  rownames(out) <- NULL
  out
}

psrf <- function(mat) {
  n_iter <- nrow(mat)
  if (n_iter < 2L || ncol(mat) < 2L || !all(is.finite(mat))) {
    return(c(W = NA_real_, B = NA_real_, var_plus = NA_real_, rhat = NA_real_))
  }
  w_within <- mean(apply(mat, 2L, stats::var))
  b_between <- n_iter * stats::var(colMeans(mat))
  var_plus <- ((n_iter - 1) / n_iter) * w_within + b_between / n_iter
  rhat <- if (w_within > 0) sqrt(var_plus / w_within) else NA_real_
  c(W = w_within, B = b_between, var_plus = var_plus, rhat = rhat)
}

psrf_sd <- function(mat) {
  sd_mat <- mat
  sd_mat[] <- NaN
  ok <- !is.na(mat) & mat >= 0
  sd_mat[ok] <- sqrt(mat[ok])
  psrf(sd_mat)[["rhat"]]
}

lincom_var <- function(c, V) {
  cvec <- as.numeric(c)
  V <- as.matrix(V)
  need(
    nrow(V) == ncol(V),
    sprintf("lincom_var: V is %d by %d. V MUST be square.", nrow(V), ncol(V))
  )
  need(
    length(cvec) == nrow(V),
    sprintf(
      "lincom_var: c has length %d and V has %d rows. They MUST agree.",
      length(cvec),
      nrow(V)
    )
  )
  as.numeric(crossprod(cvec, V %*% cvec))
}

check_poststrat <- function(fn, vecs, cell) {
  lens <- c(lengths(vecs), cell = length(cell))
  need(
    all(lens == lens[[1L]]),
    sprintf(
      "%s: %s have lengths %s. They MUST agree.",
      fn,
      paste(names(lens), collapse = ", "),
      paste(lens, collapse = ", ")
    )
  )
  need(
    !anyNA(cell),
    sprintf(
      "%s: cell holds a missing value. Every subject MUST carry a post-stratum.",
      fn
    )
  )
}

poststrat_cells <- function(fn, x, w, cell) {
  groups <- split(seq_along(x), cell, drop = TRUE)
  singleton <- sum(lengths(groups) < 2L)
  if (singleton > 0L) {
    warning(
      sprintf(
        "%s: %d cell(s) hold one subject. Their within-cell variance is not estimable and they contribute 0, so the result is a lower bound.",
        fn,
        singleton
      ),
      call. = FALSE
    )
  }
  lapply(groups, function(idx) {
    w_c <- w[idx]
    pop_c <- sum(w_c)
    ok <- length(idx) >= 2L && is.finite(pop_c) && pop_c != 0
    s2_c <- if (ok) {
      sum((x[idx] - sum(w_c * x[idx]) / pop_c)^2) / (length(idx) - 1L)
    } else {
      0
    }
    list(ok = ok, pop_c = pop_c, n_c = length(idx), s2_c = s2_c)
  })
}

poststrat_mean_var <- function(x, w, cell) {
  x <- as.numeric(x)
  w <- as.numeric(w)
  check_poststrat("poststrat_mean_var", list(x = x, w = w), cell)
  pop_n <- sum(w)
  if (!is.finite(pop_n) || pop_n == 0) {
    return(NA_real_)
  }
  cells <- poststrat_cells("poststrat_mean_var", x, w, cell)
  sum(vapply(
    cells,
    function(k) {
      if (k$ok) (k$pop_c / pop_n)^2 * k$s2_c / k$n_c else 0
    },
    numeric(1L)
  ))
}

poststrat_ratio_var <- function(a, p, w, cell) {
  a <- as.numeric(a)
  p <- as.numeric(p)
  w <- as.numeric(w)
  check_poststrat("poststrat_ratio_var", list(a = a, p = p, w = w), cell)
  d <- sum(w * p)
  if (!is.finite(d) || d == 0) {
    return(NA_real_)
  }
  h <- a - (sum(w * a) / d) * p
  cells <- poststrat_cells("poststrat_ratio_var", h, w, cell)
  sum(vapply(
    cells,
    function(k) if (k$ok) k$pop_c^2 * k$s2_c / k$n_c else 0,
    numeric(1L)
  )) /
    d^2
}

ratio_delta_var <- function(num, den, beta, V) {
  num <- as.numeric(num)
  den <- as.numeric(den)
  beta <- as.numeric(beta)
  V <- as.matrix(V)
  need(
    nrow(V) == ncol(V),
    sprintf(
      "ratio_delta_var: V is %d by %d. V MUST be square.",
      nrow(V),
      ncol(V)
    )
  )
  lens <- c(num = length(num), den = length(den), beta = length(beta))
  need(
    all(lens == nrow(V)),
    sprintf(
      "ratio_delta_var: num, den and beta have lengths %s and V has %d rows. They MUST agree.",
      paste(lens, collapse = ", "),
      nrow(V)
    )
  )
  d <- sum(den * beta)
  if (!is.finite(d) || d == 0) {
    return(NA_real_)
  }
  g <- (num - (sum(num * beta) / d) * den) / d
  as.numeric(crossprod(g, V %*% g))
}

rubin_riv_df_fmi <- function(ubar, b, m) {
  riv <- if (b > 0) (1 + 1 / m) * b / ubar else 0
  df <- if (riv > 0) (m - 1) * (1 + ubar / ((1 + 1 / m) * b))^2 else Inf
  fmi <- if (is.infinite(riv)) {
    1
  } else if (riv > 0) {
    (riv + 2 / (df + 3)) / (riv + 1)
  } else {
    0
  }
  list(df = df, fmi = fmi)
}

rubin_ci <- function(est, var, level = 0.95) {
  est <- as.numeric(est)
  var <- as.numeric(var)
  need(
    length(est) == length(var),
    sprintf(
      "rubin_ci: est has length %d and var has length %d. They MUST agree.",
      length(est),
      length(var)
    )
  )
  need(
    length(est) > 0L,
    "rubin_ci: est is empty. It MUST hold at least one estimate."
  )
  need(
    length(level) == 1L && is.finite(level) && level > 0 && level < 1,
    "rubin_ci: level MUST be one number between 0 and 1."
  )
  m <- length(est)
  qbar <- mean(est)
  ubar <- mean(var)
  b <- if (m > 1L) stats::var(est) else 0
  total_v <- ubar + (1 + 1 / m) * b
  rdf <- rubin_riv_df_fmi(ubar, b, m)
  se <- sqrt(total_v)
  mult <- stats::qt(1 - (1 - level) / 2, df = rdf$df)
  list(
    est = qbar,
    var = total_v,
    se = se,
    df = rdf$df,
    fmi = rdf$fmi,
    lwr = qbar - mult * se,
    upr = qbar + mult * se,
    level = level,
    mult = mult,
    m = m
  )
}

rubin_pool_dt <- function(dt_list, est_col, se_col, key_cols) {
  m <- length(dt_list)
  if (m == 0L) {
    return(data.table::data.table())
  }
  est_mat <- do.call(cbind, lapply(dt_list, function(d) d[[est_col]]))
  se_mat <- do.call(cbind, lapply(dt_list, function(d) d[[se_col]]))
  qbar <- rowMeans(est_mat)
  ubar <- rowMeans(se_mat^2)
  b <- if (m > 1) apply(est_mat, 1L, stats::var) else rep(0, length(qbar))
  total_v <- ubar + (1 + 1 / m) * b
  riv <- data.table::fifelse(m > 1L & b > 0, (1 + 1 / m) * b / ubar, 0)
  df_row <- data.table::fifelse(riv > 0, (m - 1) * (1 + 1 / riv)^2, Inf)
  fmi <- data.table::fifelse(
    is.infinite(riv),
    1,
    data.table::fifelse(riv > 0, (riv + 2 / (df_row + 3)) / (riv + 1), 0)
  )
  out <- data.table::copy(dt_list[[1L]][, ..key_cols])
  out[, (est_col) := qbar]
  out[, (se_col) := sqrt(pmax(total_v, 0))]
  out[, fmi := fmi]
  out[, df := df_row]
  out
}

d1_pool <- function(g_list, V_list) {
  m <- length(g_list)
  need(
    m >= 2L && length(V_list) == m,
    "d1_pool: needs m >= 2 contrast vectors and one covariance matrix per vector."
  )
  check_d1_names(g_list, V_list)
  need(
    !anyNA(unlist(g_list)) && !anyNA(unlist(V_list)),
    "d1_pool: a contrast or a covariance is missing (NA)."
  )
  k <- length(g_list[[1L]])
  G <- do.call(rbind, g_list)
  gbar <- colMeans(G)
  Vbar <- Reduce(`+`, V_list) / m
  need(
    rcond(Vbar) >= .Machine$double.eps,
    "d1_pool: the mean within-imputation covariance Vbar is singular."
  )
  Vinv <- solve(Vbar)
  r <- (1 + 1 / m) * sum(diag(stats::cov(G) %*% Vinv)) / k
  stat <- as.numeric(t(gbar) %*% Vinv %*% gbar) / (k * (1 + r))
  nu <- d1_df2(r, k, m)
  list(
    stat = stat,
    df1 = k,
    df2 = nu,
    p = stats::pf(stat, k, nu, lower.tail = FALSE),
    riv = r,
    m = m
  )
}

check_d1_names <- function(g_list, V_list) {
  lab <- names(g_list[[1L]])
  same_g <- vapply(g_list, function(g) identical(names(g), lab), logical(1L))
  same_V <- vapply(
    V_list,
    function(V) identical(dimnames(V), list(lab, lab)),
    logical(1L)
  )
  need(
    !is.null(lab) && all(same_g) && all(same_V),
    "d1_pool: the contrast vectors differ in names or order across imputations."
  )
}

d1_df2 <- function(r, k, m) {
  t_df <- k * (m - 1)
  if (r == 0) {
    Inf
  } else if (t_df > 4) {
    4 + (t_df - 4) * (1 + (1 - 2 / t_df) / r)^2
  } else {
    t_df * (1 + 1 / k) * (1 + 1 / r)^2 / 2
  }
}

gls_pool <- function(x, V) {
  x <- as.numeric(x)
  k <- length(x)
  need(
    k >= 2L && identical(dim(V), c(k, k)),
    "gls_pool: x needs k >= 2 values and V MUST be a k x k matrix."
  )
  Vi1 <- solve(V, rep(1, k))
  w <- Vi1 / sum(Vi1)
  estimate <- sum(w * x)
  r <- x - estimate
  stat <- as.numeric(crossprod(r, solve(V, r)))
  list(
    estimate = estimate,
    se = sqrt(1 / sum(Vi1)),
    w = w,
    stat = stat,
    df = k - 1L,
    p = stats::pchisq(stat, k - 1L, lower.tail = FALSE)
  )
}
cov_taxonomy <- function(cv = CFG$cov_levels) {
  f5 <- c("0", "0", "0", "1", "1", "1", "2", "2", "3+")
  f6 <- c("0", "1", "2", "1", "2", "3+", "2", "3+", "3+")
  ni <- c("No", "Yes", "Yes", "No", "Yes", "Yes", "No", "Yes", "Unknown")

  f5_label_lev <- c(
    "0 infections at F5",
    "1 infection at F5",
    "2 infections at F5",
    "3+ infections at F5"
  )
  f5_level_lev <- c("F5 = 0", "F5 = 1", "F5 = 2", "F5 = 3+")
  f6_curve_lev <- c("1 infection", "2 infections", "3+ infections")

  f5_to_label <- stats::setNames(f5_label_lev, c("0", "1", "2", "3+"))
  f5_to_level <- stats::setNames(f5_level_lev, c("0", "1", "2", "3+"))
  f6_to_label <- stats::setNames(
    c("0 infections", "1 infection", "2 infections", "3+ infections"),
    c("0", "1", "2", "3+")
  )
  f6_to_curve <- stats::setNames(c(NA, f6_curve_lev), c("0", "1", "2", "3+"))

  data.table::data.table(
    covinteraction = factor(cv, levels = cv),
    f5_count = f5,
    f6_count = f6,
    new_infection = factor(ni, levels = c("No", "Yes", "Unknown")),
    f5_label = factor(unname(f5_to_label[f5]), levels = f5_label_lev),
    f5_level = factor(unname(f5_to_level[f5]), levels = f5_level_lev),
    f6_label = unname(f6_to_label[f6]),
    f6_count_curve = factor(unname(f6_to_curve[f6]), levels = f6_curve_lev),
    is_count1 = as.numeric(f6 == "1"),
    is_count2 = as.numeric(f6 == "2"),
    is_count3plus = as.numeric(f6 == "3+")
  )
}

COV_TAXONOMY <- cov_taxonomy()

add_cov_taxonomy <- function(dt) {
  dt <- data.table::copy(dt)
  dt[, .row := .I]
  dt[, .cv := as.character(covinteraction)]
  tax <- data.table::copy(COV_TAXONOMY)
  tax[, .cv := as.character(covinteraction)]
  tax[, covinteraction := NULL]
  out <- merge(dt, tax, by = ".cv", all.x = TRUE, sort = FALSE)
  data.table::setorder(out, .row)
  out[, c(".cv", ".row") := NULL]
  out[]
}
    })
  )
)
library(data.table)
library(ggplot2)
scenarios <- pbn::scenarios(CFG, only = "real")

p <- plnr::Plan$new()
pbn::add_data(
  p,
  "bss_vax2p_mi",
  raw = data_raw,
  clean = data_clean,
  cohort = function(d) data_cohort(d, "bss_vax2p_mi"),
  after_cohort = function(cp) data_arm(cp, "bss_vax2p_mi"),
  cache = TRUE
)
pbn::add_data(
  p,
  "bss_vax2p_cc",
  raw = data_raw,
  clean = data_clean,
  cohort = function(d) data_cohort(d, "bss_vax2p_cc"),
  after_cohort = function(cp) data_arm(cp, "bss_vax2p_cc"),
  cache = TRUE
)
pbn::add_data(
  p,
  "bss_confirmed_cc",
  raw = data_raw,
  clean = data_clean,
  cohort = function(d) data_cohort(d, "bss_confirmed_cc"),
  after_cohort = function(cp) data_arm(cp, "bss_confirmed_cc"),
  cache = TRUE
)
pbn::add_data(
  p,
  "bss_vaxany_cc",
  raw = data_raw,
  clean = data_clean,
  cohort = function(d) data_cohort(d, "bss_vaxany_cc"),
  after_cohort = function(cp) data_arm(cp, "bss_vaxany_cc"),
  cache = TRUE
)

arms_contrast <- names(Filter(function(s) !isTRUE(s$paf_only), CFG$arm_spec))
pbn::add_analyses(
  p,
  scenarios,
  name = "contrast",
  fn = analysis_contrast,
  arm = arms_contrast,
  outcome = CFG$outcomes_contrast
)
pbn::add_analyses(
  p,
  scenarios,
  name = "paf",
  fn = analysis_paf,
  arm = names(CFG$arm_spec),
  outcome = CFG$outcomes_paf
)
pbn::add_analyses(
  p,
  scenarios,
  name = "common_support",
  fn = analysis_common_support,
  outcome = CFG$outcomes_contrast
)
pbn::add_analyses(
  p,
  scenarios,
  name = "prex",
  fn = analysis_prex,
  pair = paste(CFG$prex_pairs$arm, CFG$prex_pairs$spec, sep = "__"),
  outcome = CFG$outcomes_prex
)
pbn::add_analyses(
  p,
  scenarios,
  name = "prex_emq",
  fn = analysis_prex_emq,
  arm = unique(CFG$prex_pairs$arm),
  outcome = CFG$outcomes_emq
)
pbn::add_analyses(
  p,
  scenarios,
  name = "waning_assumption",
  fn = analysis_waning_assumption,
  outcome = CFG$outcomes
)
pbn::add_analyses(
  p,
  scenarios,
  name = "fit_rows",
  fn = analysis_fit_rows,
  arm = names(CFG$arm_spec),
  outcome = CFG$outcomes_paf
)
pbn::add_analyses(
  p,
  scenarios,
  name = "mice_diagnostics",
  fn = analysis_mice_diagnostics
)
pbn::add_analyses(
  p,
  scenarios,
  name = "exclusion_log",
  fn = analysis_exclusion_log
)
pbn::add_analyses(
  p,
  scenarios,
  name = "tables_input",
  fn = analysis_tables_input
)
pbn::add_analyses(p, scenarios, name = "fig2", fn = analysis_fig2)
pbn::add_analyses(p, scenarios, name = "descriptive", fn = analysis_descriptive)
pbn::add_analyses(p, scenarios, name = "enrol", fn = analysis_enrol)
r <- pbn::run_plan(p, workers = 1)
pbn::save_results(
  r,
  p,
  scenarios,
  gitexclude = c("fit_rows", "tables_input", "fig2")
)

pbn::make_outputs(make_output, scenarios)

