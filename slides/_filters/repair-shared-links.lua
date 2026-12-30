-- Repair links inherited from the pinned shared slide includes in these decks.
local destinations = {
  ["#/"] = "#title-slide",
  ["#confidence-intervals-for-variances"] = "#confidence-interval-for-a-variance",
  ["#exp-families"] = "01-intro.html#exp-families",
  ["#likelihoodratiotests_simple"] = "#likelihoodratiotests",
}

function Link(link)
  local destination = destinations[link.target]
  if destination then
    link.target = destination
    return link
  end
end

-- Add the companion course to the approval-rating summary in MATH 563.
function Span(span)
  if span.classes:includes("bayesian-interval") then
    return {span, pandoc.Space(), pandoc.Str("(see"), pandoc.Space(),
      pandoc.Link("MATH 574", "https://fjhickernell.github.io/MATH574Spring2027/"), pandoc.Str(")")}
  end
end
