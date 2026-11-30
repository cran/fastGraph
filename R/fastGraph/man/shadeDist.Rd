\name{shadeDist}
\alias{shadeDist}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
%%  ~~function to do ... ~~
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
shadeDist(xshade = NULL, ddist = "dnorm", parm1 = NULL, parm2 = NULL, lower.tail = TRUE, xlab = NULL, xmin = NULL, xmax = NULL, xtic = TRUE, digits.prob = 4, digits.xtic = 3, is.discrete = NULL, additional.x.range = NULL, main = NULL, col = c("black", "red"), lwd = 2, ...)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{xshade}{
%%     ~~Describe \code{xshade} here~~
}
  \item{ddist}{
%%     ~~Describe \code{ddist} here~~
}
  \item{parm1}{
%%     ~~Describe \code{parm1} here~~
}
  \item{parm2}{
%%     ~~Describe \code{parm2} here~~
}
  \item{lower.tail}{
%%     ~~Describe \code{lower.tail} here~~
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
  \item{xtic}{
%%     ~~Describe \code{xtic} here~~
}
  \item{digits.prob}{
%%     ~~Describe \code{digits.prob} here~~
}
  \item{digits.xtic}{
%%     ~~Describe \code{digits.xtic} here~~
}
  \item{is.discrete}{
%%     ~~Describe \code{is.discrete} here~~
}
  \item{additional.x.range}{
%%     ~~Describe \code{additional.x.range} here~~
}
  \item{main}{
%%     ~~Describe \code{main} here~~
}
  \item{col}{
%%     ~~Describe \code{col} here~~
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
function (xshade = NULL, ddist = "dnorm", parm1 = NULL, parm2 = NULL, 
    lower.tail = TRUE, xlab = NULL, xmin = NULL, xmax = NULL, 
    xtic = TRUE, digits.prob = 4, digits.xtic = 3, is.discrete = NULL, 
    additional.x.range = NULL, main = NULL, col = c("black", 
        "red"), lwd = 2, ...) 
{
    if (ddist != "dprop" & !is.null(xshade)) {
        num.grid.points <- 10001
        ylimchisq1 <- 1.2
        options(warn = -1)
        if (!is.character(ddist)) 
            stop("'ddist' must be a probability density function in character format.")
        if (substring(ddist, 1, 1) != "d") 
            stop("'ddist' must be a probability density function in character format.")
        if (!is.function(try(match.fun(ddist), silent = TRUE))) 
            stop("'ddist' must be a probability density function in character format.")
        if (!is.numeric(xshade) & !is.null(xshade)) 
            stop("'xshade' must be numeric or NULL.")
        if (!is.numeric(parm1) & !is.null(parm1)) 
            stop("'parm1' must be numeric or NULL.")
        if (!is.numeric(parm2) & !is.null(parm2)) 
            stop("'parm2' must be numeric or NULL.")
        if (!is.numeric(xmin) & !is.null(xmin)) 
            stop("'xmin' must be numeric or NULL.")
        if (!is.numeric(xmax) & !is.null(xmax)) 
            stop("'xmax' must be numeric or NULL.")
        if (!is.numeric(xtic) & !is.logical(xtic)) 
            stop("'xtic' must be numeric or logical.")
        if (!is.numeric(additional.x.range) & !is.null(additional.x.range)) 
            stop("'additional.x.range' must be numeric or NULL.")
        if (!is.numeric(digits.prob)) 
            stop("'digits.prob' must be numeric.")
        if (!is.numeric(digits.xtic)) 
            stop("'digits.xtic' must be numeric.")
        if (!is.numeric(lwd)) 
            stop("'lwd' must be numeric.")
        if (!is.logical(is.discrete) & !is.null(is.discrete)) 
            stop("'is.discrete' must be logical or NULL.")
        if (!is.logical(lower.tail)) 
            stop("'lower.tail' must be logical.")
        if (!is.character(xlab) & !is.null(xlab)) 
            stop("'xlab' must be character or NULL.")
        if (!is.character(main) & !is.null(main)) 
            stop("'main' must be character or NULL.")
        all.discrete = c("dbinom", "dgeom", "dhyper", "dnbinom", 
            "dpois")
        if (!is.null(is.discrete)) 
            discrete.pdf = is.discrete
        if (is.null(is.discrete)) 
            discrete.pdf = (ddist \%in\% all.discrete)
        if (is.null(xlab)) {
            xlab = "X"
            if (ddist == "dnorm") {
                if (is.null(c(parm1, parm2))) 
                  xlab = "Z"
                if (!is.null(parm1) & is.null(parm2)) {
                  if (parm1 == 0) 
                    xlab = "Z"
                }
                if (!is.null(parm1) & !is.null(parm2)) {
                  if (parm1 == 0 & parm2 == 1) 
                    xlab = "Z"
                }
            }
            if (xlab == "Z") {
                parm1 = 0
                parm2 = 1
            }
            if (ddist == "dnorm" & is.null(parm2)) 
                parm2 == 1
            temp <- c(parm1, parm2)
            if (ddist == "dt" & length(temp) == 1) 
                xlab = bquote(T[.(temp[1])])
            if (ddist == "dt" & length(temp) == 2) 
                xlab = bquote(T[.(temp[1]) ~ "," ~ .(temp[2])])
            if (ddist == "dchisq" & length(temp) == 1) 
                xlab = bquote({
                  chi^2
                }[(.(temp[1]))])
            if (ddist == "dchisq" & length(temp) == 2) 
                xlab = bquote({
                  chi^2
                }[(.(temp[1]) ~ "," ~ .(temp[2]))])
            if (ddist == "df" & length(temp) == 2) 
                xlab = bquote(F[.(temp[1]) ~ "," ~ .(temp[2])])
            if (ddist == "df" & length(temp) == 3) 
                xlab = bquote(F[.(temp[1]) ~ "," ~ .(temp[2]) ~ 
                  "," ~ .(temp[3])])
        }
        parm1 <- c(parm1, parm2)
        temp.vec <- getMinMax(xmin, xmax, ddist, parm1)
        if (is.null(xshade)) {
            xshade <- temp.vec$medianA
        }
        if (length(xshade) != 1 & length(xshade) != 2) 
            stop("xshade must have length 1 or 2.")
        if (length(xshade) == 2) {
            if (xshade[1] > xshade[2]) {
                temp <- xshade[1]
                xshade[1] <- xshade[2]
                xshade[2] <- temp
            }
        }
        if (is.null(xmin) || is.null(xmax)) {
            xmin <- temp.vec$xmin
            xmax <- temp.vec$xmax
            xmin.temp <- min(xmin, xshade[1] - (xmax - xmin) * 
                0.1)
            xmax.temp <- max(xmax, xshade[length(xshade)] + (xmax - 
                xmin) * 0.1)
            xmin <- xmin.temp
            xmax <- xmax.temp
        }
        else {
            if (xmin > xmax) {
                temp <- xmin
                xmin <- xmax
                xmax <- temp
            }
        }
        pdist <- paste("p", substring(ddist, 2), sep = "")
        if (!is.function(try(match.fun(pdist), silent = TRUE))) 
            stop("'ddist' must have corresponding cumulative distribution function 'pdist'.")
        qdist <- paste("q", substring(ddist, 2), sep = "")
        if (!is.function(try(match.fun(qdist), silent = TRUE))) 
            stop("'ddist' must have correspoding quantile function 'qdist'.")
        f <- function(z) {
            if (length(parm1) == 0) {
                return(match.fun(ddist)(z))
            }
            if (length(parm1) == 1) {
                return(match.fun(ddist)(z, parm1[1]))
            }
            if (length(parm1) == 2) {
                return(match.fun(ddist)(z, parm1[1], parm1[2]))
            }
            if (length(parm1) == 3) {
                return(match.fun(ddist)(z, parm1[1], parm1[2], 
                  parm1[3]))
            }
            if (length(parm1) == 4) {
                return(match.fun(ddist)(z, parm1[1], parm1[2], 
                  parm1[3], parm1[4]))
            }
            if (length(parm1) == 5) {
                return(match.fun(ddist)(z, parm1[1], parm1[2], 
                  parm1[3], parm1[4], parm1[5]))
            }
        }
        g <- function(z, lower.tail = TRUE) {
            if (length(parm1) == 0) {
                return(match.fun(pdist)(z, lower.tail = lower.tail))
            }
            if (length(parm1) == 1) {
                return(match.fun(pdist)(z, parm1[1], lower.tail = lower.tail))
            }
            if (length(parm1) == 2) {
                return(match.fun(pdist)(z, parm1[1], parm1[2], 
                  lower.tail = lower.tail))
            }
            if (length(parm1) == 3) {
                return(match.fun(pdist)(z, parm1[1], parm1[2], 
                  parm1[3], lower.tail = lower.tail))
            }
            if (length(parm1) == 4) {
                return(match.fun(pdist)(z, parm1[1], parm1[2], 
                  parm1[3], parm1[4], lower.tail = lower.tail))
            }
            if (length(parm1) == 5) {
                return(match.fun(pdist)(z, parm1[1], parm1[2], 
                  parm1[3], parm1[4], parm1[5], lower.tail = lower.tail))
            }
        }
        h <- function(z) {
            if (length(parm1) == 0) {
                return(match.fun(qdist)(z))
            }
            if (length(parm1) == 1) {
                return(match.fun(qdist)(z, parm1[1]))
            }
            if (length(parm1) == 2) {
                return(match.fun(qdist)(z, parm1[1], parm1[2]))
            }
            if (length(parm1) == 3) {
                return(match.fun(qdist)(z, parm1[1], parm1[2], 
                  parm1[3]))
            }
            if (length(parm1) == 4) {
                return(match.fun(qdist)(z, parm1[1], parm1[2], 
                  parm1[3], parm1[4]))
            }
            if (length(parm1) == 5) {
                return(match.fun(qdist)(z, parm1[1], parm1[2], 
                  parm1[3], parm1[4], parm1[5]))
            }
        }
        x <- xmin + (xmax - xmin) * (0:num.grid.points)/num.grid.points
        options(warn = -1)
        options(warn = 0)
        if (discrete.pdf) {
            xmin <- ceiling(xmin)
            xmax <- floor(xmax)
            x <- xmin:xmax
        }
        if (length(xshade) == 2 & xshade[1] > xshade[2]) {
            temp <- xshade[1]
            xshade[1] <- xshade[2]
            xshade[2] <- temp
        }
        if (xshade[1] < xmin || xshade[length(xshade)] > xmax) 
            stop("xshade must be between xmin and xmax.")
        if (lower.tail & length(xshade) == 1) {
            the.prob <- g(xshade)
            x1 <- x[x <= xshade]
        }
        if (!lower.tail & length(xshade) == 1) {
            the.prob <- g(xshade, lower.tail = FALSE)
            x1 <- x[x > xshade]
        }
        if (!lower.tail & length(xshade) == 2) {
            the.prob <- g(xshade[2]) - g(xshade[1], lower.tail = TRUE)
            x1 <- x[xshade[1] < x & x <= xshade[2]]
        }
        if (lower.tail & length(xshade) == 2) {
            the.prob <- g(xshade[1]) + g(xshade[2], lower.tail = FALSE)
            x1 <- x[x <= xshade[1]]
            x2 <- x[x > xshade[2]]
        }
        maxA <- ifelse(((ddist \%in\% c("dchisq", "df")) && parm1[1] == 
            1), min(ylimchisq1, max(f(x), na.rm = TRUE)), max(f(x)))
        ylim1 <- c(min(f(x), na.rm = TRUE), maxA)
        if (is.null(main)) 
            main = paste(c("Probability is", prettyNum(the.prob, 
                digits = digits.prob)), collapse = " ")
        if (discrete.pdf) {
            plot(x, f(x), xlim = c(xmin, xmax), ylim = ylim1, 
                type = "h", xlab = xlab, ylab = "probability  density  function", 
                xaxt = "n", main = main, col = col[1], lwd = lwd, 
                ...)
            curve(f, min(x1), max(x1), (max(x1) - min(x1) + 1), 
                add = TRUE, type = "h", xaxt = "n", col = col[2], 
                lwd = lwd, ...)
            if (lower.tail == TRUE & length(xshade) == 2) {
                curve(f, min(x2), max(x2), (max(x2) - min(x2) + 
                  1), add = TRUE, type = "h", xaxt = "n", col = col[2], 
                  lwd = lwd, ...)
            }
        }
        else {
            plot(x1, f(x1), xlim = c(xmin, xmax), ylim = ylim1, 
                type = "h", xlab = xlab, ylab = "probability  density  function", 
                xaxt = "n", main = main, col = col[2], ...)
            if (lower.tail == TRUE & length(xshade) == 2) {
                curve(f, min(x2), max(x2), num.grid.points, add = TRUE, 
                  type = "h", xaxt = "n", col = col[2])
            }
            curve(f, xmin, xmax, num.grid.points, add = TRUE, 
                type = "p", xaxt = "n", pch = 20, cex = 0.5, 
                col = col[1])
            if (length(additional.x.range) >= 2) 
                curve(f, min(additional.x.range), max(additional.x.range), 
                  num.grid.points, add = TRUE, type = "p", xaxt = "n", 
                  pch = 20, cex = 0.5, col = col[1])
        }
        if (!is.logical(xtic)) 
            axis(1, at = xtic, labels = xtic)
        if (is.logical(xtic)) {
            if (!xtic) 
                axis(1)
            if (xtic) {
                if (length(xshade) == 1) 
                  xtic0 = prettyNum(c(h(0.5), 2 * h(0.5) - xshade, 
                    xshade), digits = digits.xtic)
                if (length(xshade) == 2) 
                  xtic0 = prettyNum(c(h(0.5), xshade), digits = digits.xtic)
                if (ddist \%in\% c("dchisq", "df")) 
                  xtic0 = prettyNum(c(h(0.5), xshade, 0), digits = digits.xtic)
                axis(1, at = xtic0, labels = xtic0)
            }
        }
    }
    if (ddist != "dprop" & is.null(xshade)) 
        plotDist(distA = ddist, parmA1 = parm1, parmA2 = parm2, 
            xlab = xlab, xmin = xmin, xmax = xmax, col = col, 
            is.discrete = is.discrete, additional.x.range = additional.x.range, 
            lwd = lwd, ...)
    if (ddist == "dprop") 
        shadePhat(xshade = xshade, size = parm1, prob = parm2, 
            lower.tail = lower.tail, xmin = xmin, xmax = xmax, 
            xlab = xlab, xtic = xtic, digits.prob = digits.prob, 
            digits.xtic = digits.xtic, main = main, col = col, 
            lwd = lwd, ...)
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
