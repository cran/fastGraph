\name{plotLine}
\alias{plotLine}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
%%  ~~function to do ... ~~
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
plotLine(x, y = NULL, data = NULL, xlab = NULL, ylab = NULL, pch = 19, col = c("black", "red"), digits.intercept = NULL, digits.slope = NULL, ...)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
%%     ~~Describe \code{x} here~~
}
  \item{y}{
%%     ~~Describe \code{y} here~~
}
  \item{data}{
%%     ~~Describe \code{data} here~~
}
  \item{xlab}{
%%     ~~Describe \code{xlab} here~~
}
  \item{ylab}{
%%     ~~Describe \code{ylab} here~~
}
  \item{pch}{
%%     ~~Describe \code{pch} here~~
}
  \item{col}{
%%     ~~Describe \code{col} here~~
}
  \item{digits.intercept}{
%%     ~~Describe \code{digits.intercept} here~~
}
  \item{digits.slope}{
%%     ~~Describe \code{digits.slope} here~~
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
function (x, y = NULL, data = NULL, xlab = NULL, ylab = NULL, 
    pch = 19, col = c("black", "red"), digits.intercept = NULL, 
    digits.slope = NULL, ...) 
{
    if (!is.numeric(digits.intercept) & !is.null(digits.intercept)) 
        stop("'digits.intercept' must be numeric or NULL.")
    if (!is.numeric(digits.slope) & !is.null(digits.slope)) 
        stop("'digits.slope' must be numeric or NULL.")
    if (length(col) == 1) 
        col <- rep(col, 2)
    if (is.null(y)) 
        form = x
    if (!is.null(y)) 
        form = y ~ x
    if (is.null(xlab)) 
        xlab = colnames(model.frame(lm(form, data = data)))[2]
    if (is.null(ylab)) 
        ylab = colnames(model.frame(lm(form, data = data)))[1]
    z <- lm(form, data = data)
    intercept <- as.numeric(z$coefficients[1])
    slope <- as.numeric(z$coefficients[2])
    main1 <- c("Simple Linear Regression Line", paste(ylab, "=", 
        format(intercept, digits = digits.intercept), ifelse(slope >= 
            0, "+", "-"), format(abs(slope), digits = digits.slope), 
        xlab))
    ylim <- c(min(c(model.frame(z)[, 1], fitted(z))), max(c(model.frame(z)[, 
        1], fitted(z))))
    plot(form, ylim = ylim, data = data, type = "p", xlab = xlab, 
        ylab = ylab, main = main1, col = col[1], pch = pch, ...)
    abline(a = intercept, b = slope, col = col[2], lwd = 2)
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
