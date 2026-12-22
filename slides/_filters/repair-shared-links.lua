-- Repair links inherited from the pinned shared slide includes in these decks.
local destinations = {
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
