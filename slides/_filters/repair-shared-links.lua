-- Repair links inherited from the pinned shared slide includes in these decks.
local destinations = {
  ["#/"] = "#title-slide",
  ["#confidence-intervals-for-variances"] = "#confidence-interval-for-a-variance",
  ["#exp-families"] = "01-intro.html#/exp-families",
  ["#likelihoodratiotests_simple"] = "#likelihoodratiotests",
}

function Link(link)
  local destination = destinations[link.target]
  if destination then
    link.target = destination
    return link
  end
end

-- Add the course perspective below the shared approval-rating summary.
function Pandoc(doc)
  for index, block in ipairs(doc.blocks) do
    if block.t == "BulletList" then
      local approval_summary = false
      doc.blocks[index] = block:walk({
        Span = function(span)
          if span.classes:includes("bayesian-interval") then
            approval_summary = true
            return {span, pandoc.Space(), pandoc.Str("(see"), pandoc.Space(),
              pandoc.Link("MATH 574", "https://fjhickernell.github.io/MATH574Spring2027/"), pandoc.Str(")")}
          end
        end
      })
      if approval_summary then
        local message = "MATH 563 takes a primarily frequentist (classical) approach to inference, " ..
          "with an emphasis on confidence intervals and hypothesis tests"
        doc.blocks:insert(index + 1, pandoc.Div({pandoc.Para(message)}, {class = "key-point"}))
        break
      end
    end
  end
  return doc
end
