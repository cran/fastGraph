\name{getMinMax}
\alias{getMinMax}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
%%  ~~function to do ... ~~
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
getMinMax(xmin = NULL, xmax = NULL, distA, parmA1 = NULL, parmA2 = NULL, distB = NULL, parmB1 = NULL, parmB2 = NULL, distC = NULL, parmC1 = NULL, parmC2 = NULL)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{xmin}{
%%     ~~Describe \code{xmin} here~~
}
  \item{xmax}{
%%     ~~Describe \code{xmax} here~~
}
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
function (xmin = NULL, xmax = NULL, distA, parmA1 = NULL, parmA2 = NULL, 
    distB = NULL, parmB1 = NULL, parmB2 = NULL, distC = NULL, 
    parmC1 = NULL, parmC2 = NULL) 
{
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
    pmin <- 0.125
    amountover <- 1
    buffer <- 0.15
    return.now <- FALSE
    medianA <- medianB <- medianC <- NULL
    parmA1 <- c(parmA1, parmA2)
    parmB1 <- c(parmB1, parmB2)
    parmC1 <- c(parmC1, parmC2)
    if (!is.null(xmin) & !is.null(xmax)) 
        medianA <- medianB <- medianC <- mean(xmin, xmax)
    if (return.now & (is.null(xmin) || is.null(xmax))) 
        stop("Neither `xmin' nor `xmax' can be NULL for this distribution.")
    if (!return.now) {
        if (!is.null(distA)) 
            qdistA <- paste("q", substring(distA, 2), sep = "")
        if (!is.null(distB)) 
            qdistB <- paste("q", substring(distB, 2), sep = "")
        if (!is.null(distC)) 
            qdistC <- paste("q", substring(distC, 2), sep = "")
        if (!is.null(distA)) {
            qfA <- function(z) {
                if (length(parmA1) == 0) {
                  return(match.fun(qdistA)(z))
                }
                if (length(parmA1) == 1) {
                  return(match.fun(qdistA)(z, parmA1[1]))
                }
                if (length(parmA1) == 2) {
                  return(match.fun(qdistA)(z, parmA1[1], parmA1[2]))
                }
                if (length(parmA1) == 3) {
                  return(match.fun(qdistA)(z, parmA1[1], parmA1[2], 
                    parmA1[3]))
                }
                if (length(parmA1) == 4) {
                  return(match.fun(qdistA)(z, parmA1[1], parmA1[2], 
                    parmA1[3], parmA1[4]))
                }
                if (length(parmA1) == 5) {
                  return(match.fun(qdistA)(z, parmA1[1], parmA1[2], 
                    parmA1[3], parmA1[4], parmA1[5]))
                }
            }
        }
        if (!is.null(distB)) {
            qfB <- function(z) {
                if (length(parmB1) == 0) {
                  return(match.fun(qdistB)(z))
                }
                if (length(parmB1) == 1) {
                  return(match.fun(qdistB)(z, parmB1[1]))
                }
                if (length(parmB1) == 2) {
                  return(match.fun(qdistB)(z, parmB1[1], parmB1[2]))
                }
                if (length(parmB1) == 3) {
                  return(match.fun(qdistB)(z, parmB1[1], parmB1[2], 
                    parmB1[3]))
                }
                if (length(parmB1) == 4) {
                  return(match.fun(qdistB)(z, parmB1[1], parmB1[2], 
                    parmB1[3], parmB1[4]))
                }
                if (length(parmB1) == 5) {
                  return(match.fun(qdistB)(z, parmB1[1], parmB1[2], 
                    parmB1[3], parmB1[4], parmB1[5]))
                }
            }
        }
        if (!is.null(distC)) {
            qfC <- function(z) {
                if (length(parmC1) == 0) {
                  return(match.fun(qdistC)(z))
                }
                if (length(parmC1) == 1) {
                  return(match.fun(qdistC)(z, parmC1[1]))
                }
                if (length(parmC1) == 2) {
                  return(match.fun(qdistC)(z, parmC1[1], parmC1[2]))
                }
                if (length(parmC1) == 3) {
                  return(match.fun(qdistC)(z, parmC1[1], parmC1[2], 
                    parmC1[3]))
                }
                if (length(parmC1) == 4) {
                  return(match.fun(qdistC)(z, parmC1[1], parmC1[2], 
                    parmC1[3], parmC1[4]))
                }
                if (length(parmC1) == 5) {
                  return(match.fun(qdistC)(z, parmC1[1], parmC1[2], 
                    parmC1[3], parmC1[4], parmC1[5]))
                }
            }
        }
        xminA.temp <- NULL
        xmaxA.temp <- NULL
        xminB.temp <- NULL
        xmaxB.temp <- NULL
        xminC.temp <- NULL
        xmaxC.temp <- NULL
        xmin2A.temp <- NULL
        xmax2A.temp <- NULL
        xmin2B.temp <- NULL
        xmax2B.temp <- NULL
        xmin2C.temp <- NULL
        xmax2C.temp <- NULL
        if (is.null(xmin)) {
            if (!is.null(distA)) 
                xminA.temp <- qfA(pmin)
            if (!is.null(distB)) 
                xminB.temp <- qfB(pmin)
            if (!is.null(distC)) 
                xminC.temp <- qfC(pmin)
        }
        else {
            xminA.temp <- xmin
            xminB.temp <- xmin
            xminC.temp <- xmin
        }
        if (is.null(xmax)) {
            if (!is.null(distA)) 
                xmaxA.temp <- qfA(1 - pmin)
            if (!is.null(distB)) 
                xmaxB.temp <- qfB(1 - pmin)
            if (!is.null(distC)) 
                xmaxC.temp <- qfC(1 - pmin)
        }
        else {
            xmaxA.temp <- xmax
            xmaxB.temp <- xmax
            xmaxC.temp <- xmax
        }
        if (!is.null(distA)) {
            xmin2A.temp <- xminA.temp - (xmaxA.temp - xminA.temp) * 
                amountover
            xmax2A.temp <- xmaxA.temp + (xmaxA.temp - xminA.temp) * 
                amountover
            qfA0 <- ifelse(is.na(qfA(0)), -Inf, qfA(0))
            qfA1 <- ifelse(is.na(qfA(1)), Inf, qfA(1))
            left.bounded <- (xmin2A.temp < qfA0)
            right.bounded <- (xmax2A.temp > qfA1)
            xmin2A.temp <- max(xmin2A.temp, qfA0)
            xmax2A.temp <- min(xmax2A.temp, qfA1)
            if (left.bounded) 
                xmin3A.temp <- xmin2A.temp - (xmax2A.temp - xmin2A.temp) * 
                  buffer
            if (right.bounded) 
                xmax3A.temp <- xmax2A.temp + (xmax2A.temp - xmin2A.temp) * 
                  buffer
            if (left.bounded) 
                xmin2A.temp <- xmin3A.temp
            if (right.bounded) 
                xmax2A.temp <- xmax3A.temp
        }
        if (!is.null(distB)) {
            xmin2B.temp <- xminB.temp - (xmaxB.temp - xminB.temp) * 
                amountover
            xmax2B.temp <- xmaxB.temp + (xmaxB.temp - xminB.temp) * 
                amountover
            qfB0 <- ifelse(is.na(qfB(0)), -Inf, qfB(0))
            qfB1 <- ifelse(is.na(qfB(1)), Inf, qfB(1))
            left.bounded <- (xmin2B.temp < qfB0)
            right.bounded <- (xmax2B.temp > qfB1)
            xmin2B.temp <- max(xmin2B.temp, qfB0)
            xmax2B.temp <- min(xmax2B.temp, qfB1)
            if (left.bounded) 
                xmin3B.temp <- xmin2B.temp - (xmax2B.temp - xmin2B.temp) * 
                  buffer
            if (right.bounded) 
                xmax3B.temp <- xmax2B.temp + (xmax2B.temp - xmin2B.temp) * 
                  buffer
            if (left.bounded) 
                xmin2B.temp <- xmin3B.temp
            if (right.bounded) 
                xmax2B.temp <- xmax3B.temp
        }
        if (!is.null(distC)) {
            xmin2C.temp <- xminC.temp - (xmaxC.temp - xminC.temp) * 
                amountover
            xmax2C.temp <- xmaxC.temp + (xmaxC.temp - xminC.temp) * 
                amountover
            qfC0 <- ifelse(is.na(qfC(0)), -Inf, qfC(0))
            qfC1 <- ifelse(is.na(qfC(1)), Inf, qfC(1))
            left.bounded <- (xmin2C.temp < qfC0)
            right.bounded <- (xmax2C.temp > qfC1)
            xmin2C.temp <- max(xmin2C.temp, qfC0)
            xmax2C.temp <- min(xmax2C.temp, qfC1)
            if (left.bounded) 
                xmin3C.temp <- xmin2C.temp - (xmax2C.temp - xmin2C.temp) * 
                  buffer
            if (right.bounded) 
                xmax3C.temp <- xmax2C.temp + (xmax2C.temp - xmin2C.temp) * 
                  buffer
            if (left.bounded) 
                xmin2C.temp <- xmin3C.temp
            if (right.bounded) 
                xmax2C.temp <- xmax3C.temp
        }
        if (is.null(xmin)) 
            xmin <- min(xmin2A.temp, xmin2B.temp, xmin2C.temp)
        if (is.null(xmax)) 
            xmax <- max(xmax2A.temp, xmax2B.temp, xmax2C.temp)
        if (xmin > xmax) {
            temp <- xmin
            xmin <- xmax
            xmax <- temp
        }
        medianA <- ifelse(is.null(distA), NA, qfA(0.5))
        medianB <- ifelse(is.null(distB), NA, qfB(0.5))
        medianC <- ifelse(is.null(distC), NA, qfC(0.5))
    }
    structure(list(xmin = xmin, xmax = xmax, medianA = medianA, 
        medianB = medianB, medianC = medianC))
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
