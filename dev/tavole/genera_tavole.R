# Valori delle tavole di dev/tavole/tavole_normale_t.tex (A4 fronte/retro):
# Phi(z) della normale standard, valori critici di Z e della t di Student,
# tutti a 4 cifre significative. Scrive i frammenti LaTeX tab_*.tex accanto
# a questo file.
#
# Dalla radice del repo:
#   Rscript --vanilla dev/tavole/genera_tavole.R
#   cd dev/tavole && lualatex tavole_normale_t.tex && cd ../..
#   cp dev/tavole/tavole_normale_t.pdf slides/

out_dir <- "dev/tavole"

# 4 cifre significative, zeri finali compresi ("0.5000", "1.960", "3183")
sig4 <- function(x) {
  sub("\\.$", "", formatC(signif(x, 4), digits = 4, format = "fg", flag = "#"))
}

# alfa: 0.25-0.05 ogni 0.05, poi 0.05, 0.025, 0.01 per potenze di 10
alpha_lab <- c(
  "0.25", "0.20", "0.15", "0.10", "0.05", "0.025", "0.01",
  "0.005", "0.0025", "0.001", "0.0005", "0.00025", "0.0001",
  "0.00005", "0.000025", "0.00001"
)
alpha <- as.numeric(alpha_lab)
decimali <- nchar(sub(".*\\.", "", alpha_lab))
uno_meno_alpha_lab <- mapply(
  function(x, d) formatC(x, format = "f", digits = d),
  1 - alpha, decimali
)

# gruppo di cinque righe: filetto sottile dopo l'ultima
riga <- function(celle) paste(paste(celle, collapse = " & "), "\\\\")
con_gruppi <- function(righe, ogni = 5) {
  out <- character()
  for (i in seq_along(righe)) {
    out <- c(out, righe[i])
    if (i %% ogni == 0 && i < length(righe)) out <- c(out, "\\gruppo")
  }
  out
}


# Fronte: Phi(z) per z = 0.00, ..., 3.89 ----------------------------------
# Da z = 3.90 Phi(z) > 0.99995: a 4 cifre sarebbe 1.000 in tutta la riga.
unita_decimi <- 0:38  # righe 0.0, 0.1, ..., 3.8
centesimi <- 0:9
phi <- outer(unita_decimi, centesimi, function(i, j) pnorm((10 * i + j) / 100))
stopifnot(max(phi) < 0.99995)

intestazione <- riga(c("$z$", sprintf("0.0%d", centesimi)))
corpo <- vapply(seq_along(unita_decimi), function(r) {
  riga(c(sprintf("%.1f", unita_decimi[r] / 10), sig4(phi[r, ])))
}, character(1))

writeLines(c(
  "\\begin{tabular}{>{\\bfseries}c*{10}{c}}",
  "\\toprule",
  intestazione,
  "\\midrule",
  con_gruppi(corpo),
  "\\bottomrule",
  "\\end{tabular}"
), file.path(out_dir, "tab_normale.tex"))


# Fronte: valori critici di Z -------------------------------------------
z_crit <- qnorm(alpha, lower.tail = FALSE)

corpo_z <- vapply(seq_along(alpha), function(k) {
  riga(c(alpha_lab[k], uno_meno_alpha_lab[k], sig4(z_crit[k])))
}, character(1))

writeLines(c(
  "\\begin{tabular}{l>{\\color{grigio}}l>{\\bfseries}l}",
  "\\toprule",
  riga(c("$\\alpha$", "{\\color{grigio}$1-\\alpha$}", "$z_{1-\\alpha}$")),
  "\\midrule",
  con_gruppi(corpo_z, ogni = 4),
  "\\bottomrule",
  "\\end{tabular}"
), file.path(out_dir, "tab_z.tex"))


# Retro: valori critici della t ------------------------------------------
# Colonne fino a 0.0001: oltre, t con 1 gl supera le 4 cifre intere.
colonne_t <- seq_len(which(alpha_lab == "0.0001"))
gl <- c(1:50, seq(55, 100, 5), seq(110, 150, 10), Inf)
t_crit <- outer(gl, alpha[colonne_t], function(g, a) qt(a, g, lower.tail = FALSE))
t_txt <- matrix(sig4(t_crit), nrow = length(gl))

# allineamento sul punto decimale: cifre intere e decimali massime per colonna
formato <- apply(t_txt, 2, function(v) {
  intere <- max(nchar(sub("\\..*", "", v)))
  dec <- max(ifelse(grepl("\\.", v), nchar(sub(".*\\.", "", v)), 0))
  sprintf("%d.%d", intere, dec)
})
spec <- paste0(
  ">{\\bfseries}r",
  paste0("S[table-format=", formato, "]", collapse = "")
)

gl_lab <- ifelse(is.infinite(gl), "$\\infty$", as.character(gl))
corpo_t <- vapply(seq_along(gl), function(r) {
  riga(c(gl_lab[r], t_txt[r, ]))
}, character(1))

writeLines(c(
  paste0("\\begin{tabular}{", spec, "}"),
  "\\toprule",
  riga(c("gl\\hfill$\\alpha$", paste0("{\\bfseries ", alpha_lab[colonne_t], "}"))),
  riga(c(
    "\\hfill{\\color{grigio}$1-\\alpha$}",
    paste0("{\\color{grigio}", uno_meno_alpha_lab[colonne_t], "}")
  )),
  "\\midrule",
  con_gruppi(corpo_t),
  "\\bottomrule",
  "\\end{tabular}"
), file.path(out_dir, "tab_t.tex"))
