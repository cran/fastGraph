\name{plotDist}
\alias{plotDist}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
%%  ~~function to do ... ~~
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
plotDist(distA = "dnorm", parmA1 = NULL, parmA2 = NULL, distB = NULL, parmB1 = NULL, parmB2 = NULL, distC = NULL, parmC1 = NULL, parmC2 = NULL, xlab = NULL, xmin = NULL, xmax = NULL, col = c("black", "red", "darkgreen"), is.discrete = NULL, additional.x.range = NULL, lwd = 2, ...)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{distA}{
%%     ~~Describe \code{distA} here~~
}
  \item{parmA1}{
%%     ~~Describe \code{parmA1} here~~
}
  \item{parmA2}{
%%     ~~Describe \code{parmA2} here~~
}
  \item{distB}{
%%     ~~Describe \code{distB} here~~
}
  \item{parmB1}{
%%     ~~Describe \code{parmB1} here~~
}
  \item{parmB2}{
%%     ~~Describe \code{parmB2} here~~
}
  \item{distC}{
%%     ~~Describe \code{distC} here~~
}
  \item{parmC1}{
%%     ~~Describe \code{parmC1} here~~
}
  \item{parmC2}{
%%     ~~Describe \code{parmC2} here~~
}
  \item{xlab}{
%%     ~~Describe \code{xlab} here~~
}
  \item{xmin}{
%%     ~~Describe \code{xmin} here~~
}
  \item{xmax}{
%%     ~~Describe \code{xmax} here~~
}
  \item{col}{
%%     ~~Describe \code{col} here~~
}
  \item{is.discrete}{
%%     ~~Describe \code{is.discrete} here~~
}
  \item{additional.x.range}{
%%     ~~Describe \code{additional.x.range} here~~
}
  \item{lwd}{
%%     ~~Describe \code{lwd} here~~
}
  \item{\dots}{
%%     ~~Describe \code{\dots} here~~
}
}
\details{
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
%%  \item{comp1 }{Description of 'comp1'}
%%  \item{comp2 }{Description of 'comp2'}
%% ...
}
\references{
%% ~put references to the literature/web site here ~
}
\author{
%%  ~~who you are~~
}
\note{
%%  ~~further notes~~
}

%% ~Make other sections like Warning with \section{Warning }{....} ~

\seealso{
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
##---- Should be DIRECTLY executable !! ----
##-- ==>  Define data, use random,
##--	or do  help(data=index)  for the standard data sets.

## The function is currently defined as
function (distA = "dnorm", parmA1 = NULL, parmA2 = NULL, distB = NULL, 
    parmB1 = NULL, parmB2 = NULL, distC = NULL, parmC1 = NULL, 
    parmC2 = NULL, xlab = NULL, xmin = NULL, xmax = NULL, col = c("black", 
        "red", "darkgreen"), is.discrete = NULL, additional.x.range = NULL, 
    lwd = 2, ...) 
{
    if (distA != "dprop") {
        num.grid.points <- 10001
        options(warn = -1)
        ylimchisq1 <- 1.2
        if (!is.character(distA)) 
            stop("'distA' must be a probability density function or cumulative distribution function in character format.")
        if (!(substring(distA, 1, 1) \%in\% c("d", "p"))) 
            stop("'distA' must be a probability density function or cumulative distribution in character format.")
        if (!is.function(try(match.fun(distA), silent = TRUE))) 
            stop("'distA' must be a probability density function or cumulative distribution in character format.")
        if (!is.null(distB)) {
            if (!is.character(distB)) 
                stop("'distB' must be a probability density function or cumulative distribution function in character format or NULL.")
            if (!(substring(distB, 1, 1) \%in\% c("d", "p"))) 
                stop("'distB' must be a probability density function or cumulative distribution in character format or NULL.")
            if (!is.function(try(match.fun(distB), silent = TRUE))) 
                stop("'distB' must be a probability density function or cumulative distribution in character format or NULL.")
        }
        if (!is.null(distC)) {
            if (!is.character(distC)) 
                stop("'distC' must be a probability density function or cumulative distribution function in character format or NULL.")
            if (!(substring(distC, 1, 1) \%in\% c("d", "p"))) 
                stop("'distC' must be a probability density function or cumulative distribution in character format or NULL.")
            if (!is.function(try(match.fun(distC), silent = TRUE))) 
                stop("'distC' must be a probability density function or cumulative distribution in character format or NULL.")
        }
        if (!is.numeric(parmA1) & !is.null(parmA1)) 
            stop("'parmA1' must be numeric or NULL.")
        if (!is.numeric(parmA2) & !is.null(parmA2)) 
            stop("'parmA2' must be numeric or NULL.")
        if (!is.numeric(parmB1) & !is.null(parmB1)) 
            stop("'parmB1' must be numeric or NULL.")
        if (!is.numeric(parmB2) & !is.null(parmB2)) 
            stop("'parmB2' must be numeric or NULL.")
        if (!is.numeric(parmC1) & !is.null(parmC1)) 
            stop("'parmC1' must be numeric or NULL.")
        if (!is.numeric(parmC2) & !is.null(parmC2)) 
            stop("'parmC2' must be numeric or NULL.")
        if (!is.numeric(xmin) & !is.null(xmin)) 
            stop("'xmin' must be numeric or NULL.")
        if (!is.numeric(xmax) & !is.null(xmax)) 
            stop("'xmax' must be numeric or NULL.")
        if (!is.numeric(additional.x.range) & !is.null(additional.x.range)) 
            stop("'additional.x.range' must be numeric or NULL.")
        if (!is.numeric(lwd)) 
            stop("'lwd' must be numeric.")
        if (!is.character(xlab) & !is.null(xlab)) 
            stop("'xlab' must be character or NULL.")
        all.discrete = c("dbinom", "dgeom", "dhyper", "dpois", 
            "dnbinom", "pbinom", "pgeom", "phyper", "ppois", 
            "pnbinom")
        if (!is.null(is.discrete)) 
            discrete.pdfA = is.discrete[1]
        discrete.pdfB = FALSE
        discrete.pdfC = FALSE
        if (is.null(is.discrete)) 
            discrete.pdfA = (distA \%in\% all.discrete)
        if (!is.null(distB)) {
            if (!is.null(is.discrete)) 
                discrete.pdfB = is.discrete[2]
            if (is.null(is.discrete)) 
                discrete.pdfB = (distB \%in\% all.discrete)
        }
        if (!is.null(distC)) {
            if (!is.null(is.discrete)) 
                discrete.pdfC = is.discrete[3]
            if (is.null(is.discrete)) 
                discrete.pdfC = (distC \%in\% all.discrete)
        }
        if (is.null(xlab)) {
            xlab = "X"
            if ((distA == "dnorm" || distA == "pnorm") & is.null(distB) & 
                is.null(distC)) {
                if (is.null(c(parmA1, parmA2))) 
                  xlab = "Z"
                if (!is.null(parmA1) & is.null(parmA2)) {
                  if (parmA1 == 0) 
                    xlab = "Z"
                }
                if (!is.null(parmA1) & !is.null(parmA2)) {
                  if (parmA1 == 0 & parmA2 == 1) 
                    xlab = "Z"
                }
            }
            temp = c(parmA1, parmA2)
            if (distA == "dt" || (distA == "pt" & length(temp) == 
                1)) {
                xlab = bquote(T[.(temp[1])])
                if (!is.null(distB)) {
                  xlab = "X"
                  if (length(union(union(distA, distB), union(distA, 
                    distC))) == 1) 
                    xlab = "T"
                }
            }
            if ((distA == "pt" & length(temp) == 2) | (distA == 
                "dt" & length(temp) == 2)) {
                xlab = bquote(T[.(temp[1]) ~ "," ~ .(temp[2])])
                if (!is.null(distB)) {
                  xlab = "X"
                  if (length(union(union(distA, distB), union(distA, 
                    distC))) == 1) 
                    xlab = "T"
                }
            }
            if (distA == "dchisq" || distA == "pchisq") {
                xlab = bquote({
                  chi^2
                }[(.(temp[1]))])
                if (length(temp) == 2) 
                  xlab = bquote({
                    chi^2
                  }[(.(temp[1]) ~ "," ~ .(temp[2]))])
                if (!is.null(distB)) {
                  xlab = "X"
                  if (length(union(union(distA, distB), union(distA, 
                    distC))) == 1) 
                    xlab = bquote(chi^2)
                }
            }
            if (distA == "df" || (distA == "pf" & length(temp) == 
                2)) {
                xlab = bquote(F[.(temp[1]) ~ "," ~ .(temp[2])])
                if (!is.null(distB)) {
                  xlab = "X"
                  if (length(union(union(distA, distB), union(distA, 
                    distC))) == 1) 
                    xlab = "F"
                }
            }
            if ((distA == "pf" & length(temp) == 3) || (distA == 
                "df" & length(temp) == 3)) {
                xlab = bquote(F[.(temp[1]) ~ "," ~ .(temp[2]) ~ 
                  "," ~ .(temp[3])])
                if (!is.null(distB)) {
                  xlab = "X"
                  if (length(union(union(distA, distB), union(distA, 
                    distC))) == 1) 
                    xlab = "F"
                }
            }
        }
        parmA1 <- c(parmA1, parmA2)
        parmB1 <- c(parmB1, parmB2)
        parmC1 <- c(parmC1, parmC2)
        temp.vec <- getMinMax(xmin, xmax, distA, parmA1, NULL, 
            distB, parmB1, NULL, distC, parmC1, NULL)
        xmin <- temp.vec$xmin
        xmax <- temp.vec$xmax
        if (xmin > xmax) {
            temp <- xmin
            xmin <- xmax
            xmax <- temp
        }
        x <- xmin + (xmax - xmin) * (0:num.grid.points)/num.grid.points
        x0 <- ceiling(xmin):floor(xmax)
        if (length(col) == 1) {
            col <- rep(col, 3)
        }
        if (length(col) == 2) {
            col <- c(col, col[1])
        }
        fA <- function(z) {
            if (length(parmA1) == 0) {
                return(match.fun(distA)(z))
            }
            if (length(parmA1) == 1) {
                return(match.fun(distA)(z, parmA1[1]))
            }
            if (length(parmA1) == 2) {
                return(match.fun(distA)(z, parmA1[1], parmA1[2]))
            }
            if (length(parmA1) == 3) {
                return(match.fun(distA)(z, parmA1[1], parmA1[2], 
                  parmA1[3]))
            }
            if (length(parmA1) == 4) {
                return(match.fun(distA)(z, parmA1[1], parmA1[2], 
                  parmA1[3], parmA1[4]))
            }
            if (length(parmA1) == 5) {
                return(match.fun(distA)(z, parmA1[1], parmA1[2], 
                  parmA1[3], parmA1[4], parmA1[5]))
            }
        }
        ylim1 <- NULL
        if (!is.null(distB)) {
            fB <- function(z) {
                if (length(parmB1) == 0) {
                  return(match.fun(distB)(z))
                }
                if (length(parmB1) == 1) {
                  return(match.fun(distB)(z, parmB1[1]))
                }
                if (length(parmB1) == 2) {
                  return(match.fun(distB)(z, parmB1[1], parmB1[2]))
                }
                if (length(parmB1) == 3) {
                  return(match.fun(distB)(z, parmB1[1], parmB1[2], 
                    parmB1[3]))
                }
                if (length(parmB1) == 4) {
                  return(match.fun(distB)(z, parmB1[1], parmB1[2], 
                    parmB1[3], parmB1[4]))
                }
                if (length(parmB1) == 5) {
                  return(match.fun(distB)(z, parmB1[1], parmB1[2], 
                    parmB1[3], parmB1[4], parmB1[5]))
                }
            }
        }
        if (!is.null(distC)) {
            fC <- function(z) {
                if (length(parmC1) == 0) {
                  return(match.fun(distC)(z))
                }
                if (length(parmC1) == 1) {
                  return(match.fun(distC)(z, parmC1[1]))
                }
                if (length(parmC1) == 2) {
                  return(match.fun(distC)(z, parmC1[1], parmC1[2]))
                }
                if (length(parmC1) == 3) {
                  return(match.fun(distC)(z, parmC1[1], parmC1[2], 
                    parmC1[3]))
                }
                if (length(parmC1) == 4) {
                  return(match.fun(distC)(z, parmC1[1], parmC1[2], 
                    parmC1[3], parmC1[4]))
                }
                if (length(parmC1) == 5) {
                  return(match.fun(distC)(z, parmC1[1], parmC1[2], 
                    parmC1[3], parmC1[4], parmC1[5]))
                }
            }
        }
        maxA <- ifelse(((distA \%in\% c("dchisq", "df")) && parmA1[1] == 
            1), min(ylimchisq1, max(c(fA(x), fA(x0)), na.rm = TRUE)), 
            max(c(fA(x), fA(x0))))
        ylim1 <- c(min(c(fA(x), fA(x0)), na.rm = TRUE), maxA)
        if (!is.null(distB) & is.null(distC)) {
            maxB <- ifelse(((distB \%in\% c("dchisq", "df")) && 
                parmB1[1] == 1), min(ylimchisq1, max(c(fB(x), 
                fB(x0)), na.rm = TRUE)), max(c(fB(x), fB(x0))))
            ylim1 <- c(min(c(fA(x), fB(x), fA(x0), fB(x0)), na.rm = TRUE), 
                max(maxA, maxB))
        }
        if (is.null(distB) & !is.null(distC)) {
            maxC <- ifelse(((distC \%in\% c("dchisq", "df")) && 
                parmC1[1] == 1), min(ylimchisq1, max(c(fC(x), 
                fC(x0)), na.rm = TRUE)), max(c(fC(x), fC(x0))))
            ylim1 <- c(min(c(fA(x), fC(x), fA(x0), fC(x0)), na.rm = TRUE), 
                max(maxA, maxC))
        }
        if (!is.null(distB) & !is.null(distC)) {
            maxB <- ifelse(((distB \%in\% c("dchisq", "df")) && 
                parmB1[1] == 1), min(ylimchisq1, max(c(fB(x), 
                fB(x0)), na.rm = TRUE)), max(c(fB(x), fB(x0))))
            maxC <- ifelse(((distC \%in\% c("dchisq", "df")) && 
                parmC1[1] == 1), min(ylimchisq1, max(c(fC(x), 
                fC(x0)), na.rm = TRUE)), max(c(fC(x), fC(x0))))
            ylim1 <- c(min(c(fA(x), fB(x), fC(x), fA(x0), fB(x0), 
                fC(x0)), na.rm = TRUE), max(maxA, maxB, maxC))
        }
        ylab = ""
        pdfA <- substring(distA, 1, 1) == "d"
        pdfB <- ifelse(is.null(distB), T, (substring(distB, 1, 
            1) == "d"))
        pdfC <- ifelse(is.null(distC), T, (substring(distC, 1, 
            1) == "d"))
        if (pdfA & is.null(distB) & is.null(distC)) {
            ylab <- "probability density function"
        }
        else {
            if (pdfA & pdfB & pdfB) 
                ylab <- "probability density functions"
        }
        cdfA <- substring(distA, 1, 1) == "p"
        cdfB <- ifelse(is.null(distB), T, (substring(distB, 1, 
            1) == "p"))
        cdfC <- ifelse(is.null(distC), T, (substring(distB, 1, 
            1) == "p"))
        if (cdfA & is.null(distB) & is.null(distC)) {
            ylab <- "cumulative distribution function"
        }
        else {
            if (cdfA & cdfB & cdfB) 
                ylab <- "cumulative distribution functions"
        }
        if (discrete.pdfA) {
            plot(x0, fA(x0), ylim = ylim1, type = "h", xlab = xlab, 
                ylab = ylab, col = col[1], lwd = lwd, ...)
        }
        else {
            plot(x, fA(x), ylim = ylim1, type = "p", pch = 20, 
                cex = 0.5, xlab = xlab, ylab = ylab, col = col[1], 
                ...)
        }
        if (discrete.pdfB) {
            curve(fB, x0[1], x0[length(x0)], length(x0), add = TRUE, 
                type = "h", col = col[2], lwd = lwd)
        }
        if (!is.null(distB) & !discrete.pdfB) {
            curve(fB, xmin, xmax, num.grid.points, add = TRUE, 
                type = "p", pch = 20, cex = 0.5, col = col[2])
        }
        if (discrete.pdfC) {
            curve(fC, x0[1], x0[length(x0)], length(x0), add = TRUE, 
                type = "h", col = col[3], lwd = lwd)
        }
        if (!is.null(distC) & !discrete.pdfC) {
            curve(fC, xmin, xmax, num.grid.points, add = TRUE, 
                type = "p", pch = 20, cex = 0.5, col = col[3])
        }
        if (discrete.pdfA & discrete.pdfB & !discrete.pdfC) {
            x1 <- x0[fA(x0) > fB(x0)]
            x2 <- x0[fA(x0) <= fB(x0)]
            curve(fA, x1[1], x1[length(x1)], length(x1), add = TRUE, 
                type = "h", col = col[1])
            curve(fB, x1[1], x1[length(x1)], length(x1), add = TRUE, 
                type = "h", col = col[2])
            curve(fB, x2[1], x2[length(x2)], length(x2), add = TRUE, 
                type = "h", col = col[2])
            curve(fA, x2[1], x2[length(x2)], length(x2), add = TRUE, 
                type = "h", col = col[1])
        }
        if (discrete.pdfA & !discrete.pdfB & discrete.pdfC) {
            x1 <- x0[fA(x0) > fC(x0)]
            x2 <- x0[fA(x0) <= fC(x0)]
            curve(fA, x1[1], x1[length(x1)], length(x1), add = TRUE, 
                type = "h", col = col[1])
            curve(fC, x1[1], x1[length(x1)], length(x1), add = TRUE, 
                type = "h", col = col[3])
            curve(fC, x2[1], x2[length(x2)], length(x2), add = TRUE, 
                type = "h", col = col[3])
            curve(fA, x2[1], x2[length(x2)], length(x2), add = TRUE, 
                type = "h", col = col[1])
        }
        if (!discrete.pdfA & discrete.pdfB & discrete.pdfC) {
            x1 <- x0[fB(x0) > fC(x0)]
            x2 <- x0[fB(x0) <= fC(x0)]
            curve(fB, x1[1], x1[length(x1)], length(x1), add = TRUE, 
                type = "h", col = col[2])
            curve(fC, x1[1], x1[length(x1)], length(x1), add = TRUE, 
                type = "h", col = col[3])
            curve(fC, x2[1], x2[length(x2)], length(x2), add = TRUE, 
                type = "h", col = col[3])
            curve(fB, x2[1], x2[length(x2)], length(x2), add = TRUE, 
                type = "h", col = col[2])
        }
        if (discrete.pdfA & discrete.pdfB & discrete.pdfC) {
            x1 <- x0[fA(x0) >= fB(x0) & fB(x0) >= fC(x0)]
            x2 <- x0[fA(x0) >= fC(x0) & fC(x0) >= fB(x0)]
            x3 <- x0[fB(x0) >= fA(x0) & fA(x0) >= fC(x0)]
            x4 <- x0[fB(x0) >= fC(x0) & fC(x0) >= fA(x0)]
            x5 <- x0[fC(x0) >= fA(x0) & fA(x0) >= fB(x0)]
            x6 <- x0[fC(x0) >= fB(x0) & fB(x0) >= fA(x0)]
            curve(fA, x1[1], x1[length(x1)], length(x1), add = TRUE, 
                type = "h", col = col[1])
            curve(fB, x1[1], x1[length(x1)], length(x1), add = TRUE, 
                type = "h", col = col[2])
            curve(fC, x1[1], x1[length(x1)], length(x1), add = TRUE, 
                type = "h", col = col[3])
            curve(fA, x2[1], x2[length(x2)], length(x2), add = TRUE, 
                type = "h", col = col[1])
            curve(fC, x2[1], x2[length(x2)], length(x2), add = TRUE, 
                type = "h", col = col[3])
            curve(fB, x2[1], x2[length(x2)], length(x2), add = TRUE, 
                type = "h", col = col[2])
            curve(fB, x3[1], x3[length(x3)], length(x3), add = TRUE, 
                type = "h", col = col[2])
            curve(fA, x3[1], x3[length(x3)], length(x3), add = TRUE, 
                type = "h", col = col[1])
            curve(fC, x3[1], x3[length(x3)], length(x3), add = TRUE, 
                type = "h", col = col[3])
            curve(fB, x4[1], x4[length(x4)], length(x4), add = TRUE, 
                type = "h", col = col[2])
            curve(fC, x4[1], x4[length(x4)], length(x4), add = TRUE, 
                type = "h", col = col[3])
            curve(fA, x4[1], x4[length(x4)], length(x4), add = TRUE, 
                type = "h", col = col[1])
            curve(fC, x5[1], x5[length(x5)], length(x5), add = TRUE, 
                type = "h", col = col[3])
            curve(fA, x5[1], x5[length(x5)], length(x5), add = TRUE, 
                type = "h", col = col[1])
            curve(fB, x5[1], x5[length(x5)], length(x5), add = TRUE, 
                type = "h", col = col[2])
            curve(fC, x6[1], x6[length(x6)], length(x6), add = TRUE, 
                type = "h", col = col[3])
            curve(fB, x6[1], x6[length(x6)], length(x6), add = TRUE, 
                type = "h", col = col[2])
            curve(fA, x6[1], x6[length(x6)], length(x6), add = TRUE, 
                type = "h", col = col[1])
        }
        if (!is.null(distC) & !discrete.pdfC) {
            curve(fC, xmin, xmax, num.grid.points, add = TRUE, 
                type = "p", pch = 20, cex = 0.5, col = col[3])
            if (length(additional.x.range) >= 2) 
                curve(fC, min(additional.x.range), max(additional.x.range), 
                  num.grid.points, add = TRUE, type = "p", pch = 20, 
                  cex = 0.5, col = col[3])
        }
        if (!is.null(distB) & !discrete.pdfB) {
            curve(fB, xmin, xmax, num.grid.points, add = TRUE, 
                type = "p", pch = 20, cex = 0.5, col = col[2])
            if (length(additional.x.range) >= 2) 
                curve(fB, min(additional.x.range), max(additional.x.range), 
                  num.grid.points, add = TRUE, type = "p", pch = 20, 
                  cex = 0.5, col = col[2])
        }
        if (!is.null(distA) & !discrete.pdfA) {
            curve(fA, xmin, xmax, num.grid.points, add = TRUE, 
                type = "p", pch = 20, cex = 0.5, col = col[1])
            if (length(additional.x.range) >= 2) 
                curve(fA, min(additional.x.range), max(additional.x.range), 
                  num.grid.points, add = TRUE, type = "p", pch = 20, 
                  cex = 0.5, col = col[1])
        }
    }
    if (distA == "dprop") {
        if (!is.numeric(parmA1)) 
            stop("'parmA1' must be numeric when used with 'dprop'.")
        if (!is.numeric(parmA2)) 
            stop("'parmA2' must be numeric when used with 'dprop'.")
        if (!is.numeric(xmin) & !is.null(xmin)) 
            stop("'xmin' must be numeric or NULL.")
        if (!is.numeric(xmax) & !is.null(xmax)) 
            stop("'xmax' must be numeric or NULL.")
        if (!is.numeric(lwd)) 
            stop("'lwd' must be numeric.")
        shadePhat(xshade = NULL, size = parmA1, prob = parmA2, 
            xmin = xmin, xmax = xmax, col = col, lwd = lwd, ...)
    }
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory (show via RShowDoc("KEYWORDS")):
% \keyword{ ~kwd1 }
% \keyword{ ~kwd2 }
% Use only one keyword per line.
% For non-standard keywords, use \concept instead of \keyword:
% \concept{ ~cpt1 }
% \concept{ ~cpt2 }
% Use only one concept per line.
