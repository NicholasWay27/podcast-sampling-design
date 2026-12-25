# Small, deterministic SVG writer. Coordinates use the 920 by 448 view box.
chart <- function(title, sub, body, note) {
  ink <- "#17374b"; teal <- "#006e68"; rust <- "#ae471c"; grey <- "#486174"
  lines <- c('<svg xmlns="http://www.w3.org/2000/svg" width="920" height="448" viewBox="0 0 920 448" role="img">',
             paste0("<title>", title, "</title>"),
             '<rect width="920" height="448" rx="15" fill="#f2f7f8"/>')
  add <- function(s) lines <<- c(lines, s)
  lab <- function(x,y,s,size=18,col=ink,pos="start",bold=FALSE) {
    add(sprintf('<text x="%.1f" y="%.1f" fill="%s" font-family="Arial,sans-serif" font-size="%d" text-anchor="%s" font-weight="%d">%s</text>',
                x, y, col, size, pos, if(bold) 700L else 400L, s))
  }
  seg <- function(x,y,a,b,col="#cbd9df",w=1) {
    add(sprintf('<line x1="%.2f" y1="%.2f" x2="%.2f" y2="%.2f" stroke="%s" stroke-width="%.1f"/>',
                x,y,a,b,col,w))
  }
  dot <- function(x,y,col=teal,r=8) {
    add(sprintf('<circle cx="%.2f" cy="%.2f" r="%d" fill="%s" stroke="white" stroke-width="2"/>',x,y,r,col))
  }
  lab(36,48,title,28,ink,bold=TRUE)
  lab(36,80,sub,18,grey)
  eval(substitute(body), envir=environment())
  lab(36,425,note,16,grey)
  out <- file("figure.svg", "wb")
  on.exit(close(out))
  writeLines(c(lines,"</svg>"), out, useBytes=TRUE)
}
