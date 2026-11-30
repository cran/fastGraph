\name{shadePhat}
\alias{shadePhat}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
%%  ~~function to do ... ~~
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
shadePhat(xshade = NULL, size = 1, prob = 0.5, lower.tail = TRUE, xmin = NULL, xmax = NULL, xlab = expression(hat(p)), xtic = TRUE, digits.prob = 4, digits.xtic = 3, main = NULL, col = c("black", "red"), lwd = 2, ...)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{xshade}{
%%     ~~Describe \code{xshade} here~~
}
  \item{size}{
%%     ~~Describe \code{size} here~~
}
  \item{prob}{
%%     ~~Describe \code{prob} here~~
}
  \item{lower.tail}{
%%     ~~Describe \code{lower.tail} here~~
}
  \item{xmin}{
%%     ~~Describe \code{xmin} here~~
}
  \item{xmax}{
%%     ~~Describe \code{xmax} here~~
}
  \item{xlab}{
%%     ~~Describe \code{xlab} here~~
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
function (xshade = NULL, size = 1, prob = 0.5, lower.tail = TRUE, 
    xmin = NULL, xmax = NULL, xlab = expression(hat(p)), xtic = TRUE, 
    digits.prob = 4, digits.xtic = 3, main = NULL, col = c("black", 
        "red"), lwd = 2, ...) 
{
    if (!is.numeric(xshade) & !is.null(xshade)) 
        stop("'xshade' must be numeric or NULL.")
    if (!is.numeric(size)) 
        stop("'size' must be numeric.")
    if (is.null(prob)) 
        prob = 0.5
    if (!is.numeric(prob)) 
        stop("'prob' must be numeric.")
    if (!is.numeric(xmin) & !is.null(xmin)) 
        stop("'xmin' must be numeric or NULL.")
    if (!is.numeric(xmax) & !is.null(xmax)) 
        stop("'xmax' must be numeric or NULL.")
    if (!is.logical(lower.tail)) 
        stop("'lower.tail' must be logical.")
    if (!is.numeric(lwd)) 
        stop("'lwd' must be numeric.")
    if (!is.numeric(digits.prob)) 
        stop("'digits.prob' must be numeric.")
    if (!is.numeric(digits.xtic)) 
        stop("'digits.xtic' must be numeric.")
    if (!is.numeric(xtic) & !is.logical(xtic)) 
        stop("'xtic' must be numeric or logical.")
    if (!is.character(main) & !is.null(main)) 
        stop("'main' must be character or NULL.")
    if (!(is.expression(xlab) | is.character(xlab)) & !is.null(xlab)) 
        stop("'xlab' must be an expression, character, or NULL.")
    if (is.null(size)) 
        size = 1
    if (is.null(prob)) 
        prob = 0.5
    xmin0 = xmin
    xmax0 = xmax
    if (is.null(xmin)) 
        xmin0 = min(qbinom(1e-04, size, prob)/size, xshade)
    if (is.null(xmax)) 
        xmax0 = max(qbinom(1e-04, size, prob, lower.tail = FALSE)/size, 
            xshade)
    cushion = abs(xmax0 - xmin0)/20
    if (is.null(xmin)) 
        xmin = max(xmin0 - cushion, 0)
    if (is.null(xmax)) 
        xmax = min(xmax0 + cushion, 1)
    if (is.null(xlab)) 
        xlab = expression(hat(p))
    num.grid.points <- 10001
    options(warn = -1)
    n = size
    p = prob
    if (length(xshade) != 1 & length(xshade) != 2 & !is.null(xshade)) 
        stop("xshade must have length 1 or 2 or be NULL.")
    if (length(xshade) == 2) {
        if (xshade[1] > xshade[2]) {
            temp <- xshade[1]
            xshade[1] <- xshade[2]
            xshade[2] <- temp
        }
    }
    if (xmin > xmax) {
        temp <- xmin
        xmin <- xmax
        xmax <- temp
    }
    x <- xmin + (xmax - xmin) * (0:num.grid.points)/num.grid.points
    options(warn = -1)
    options(warn = 0)
    f = function(x) {
        dbinom(x, n, p)
    }
    g = function(prop) {
        dbinom(round(prop * n), n, p)
    }
    xmin1 <- ceiling(xmin * n)
    xmax1 <- floor(xmax * n)
    x <- xmin1:xmax1
    x1 <- x2 <- NULL
    xmin9 = xmin1/n
    xmax9 = xmax1/n
    if (!is.null(xshade)) {
        if (xshade[1] < xmin || xshade[length(xshade)] > xmax) 
            stop("xshade must be between xmin and xmax.")
        if (lower.tail & length(xshade) == 1) {
            the.prob <- pbinom(xshade * n, n, p)
            x1 <- x[x <= xshade * n]
        }
        if (!lower.tail & length(xshade) == 1) {
            the.prob <- 1 - pbinom(xshade * n, n, p)
            x1 <- x[x > xshade * n]
        }
        if (!lower.tail & length(xshade) == 2) {
            the.prob <- pbinom(xshade[2] * n, n, p) - pbinom(xshade[1] * 
                n, n, p)
            x1 <- x[xshade[1] * n < x & x <= xshade[2] * n]
        }
        if (lower.tail & length(xshade) == 2) {
            the.prob <- 1 - pbinom(xshade[2] * n, n, p) + pbinom(xshade[1] * 
                n, n, p)
            x1 <- x[x <= xshade[1] * n]
            x2 <- x[x > xshade[2] * n]
        }
    }
    ylim1 <- c(0, max(f(x), na.rm = TRUE))
    if (is.null(main) & !is.null(xshade)) 
        main = paste(c("Probability is", prettyNum(the.prob, 
            digits = digits.prob)), collapse = " ")
    plot(x/n, f(x), xlim = c(xmin, xmax), ylim = ylim1, type = "h", 
        xlab = xlab, ylab = "probability  density  function", 
        xaxt = "n", main = main, col = col[1], lwd = lwd, ...)
    if (!is.null(xshade)) 
        curve(g, min(x1/n), max(x1/n), max(x1) - min(x1) + 1, 
            add = TRUE, type = "h", xaxt = "n", col = col[2], 
            lwd = lwd)
    if (lower.tail & length(xshade) == 2 & length(x2) > 0.5) {
        curve(g, min(x2/n), max(x2/n), max(x2) - min(x2) + 1, 
            add = TRUE, type = "h", xaxt = "n", col = col[2], 
            lwd = lwd)
    }
    if (is.logical(xtic)) {
        if (is.null(xshade)) 
            xtic = FALSE
        if (!xtic) 
            axis(1)
        if (xtic) {
            if (length(xshade) == 1) 
                xtic = prettyNum(c(xshade, 2 * p - xshade, p, 
                  xmin9, xmax9), digits = digits.xtic)
            if (length(xshade) == 2) 
                xtic = prettyNum(c(xshade, p, xmin9, xmax9), 
                  digits = digits.xtic)
            axis(1, at = xtic, labels = xtic)
        }
    }
    if (!is.logical(xtic)) 
        axis(1, at = xtic, labels = xtic)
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
