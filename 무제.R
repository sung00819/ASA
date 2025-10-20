attributes(design_matrix) <- c(
  attributes(design_matrix),
  list(
    x_values = x_values,
    knots = knots,
    degree = degree
  )
)
class(design_matrix) <- "basis"


attr(design_matrix, "x_values") <- x_values
attr(design_matrix, "knots") <- knots
attr(design_matrix, "degree") <- degree
class(design_matrix) <- "basis"


plot.basis=function(basis_obj,... ){
  x_values-attr(basis_obj,'x_values')
  
  matplot(x_values,basis_obj,type='l',
          lty=1,col=rainbow(ncol(basis_obj)),
  xlab='x',ylab='B_spline_values',...)
}

plot(a,lwd=2,main='B-spline basis')