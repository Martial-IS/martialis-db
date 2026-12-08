# A dated state (martialis:specializationOf) holds what its resource holds
# unless it states its own value. This pass writes the resource's
# sourceClassification and lineageTradition on each state that states none,
# so the rules after it (30-prov-primary-source, 31-tradition-only) and any
# consumer read one triple instead of walking specializationOf. peerReview
# is inherited by 32-peer-review-inherit, which also walks partOf.
PREFIX martialis: <https://w3id.org/martialis/ontology#>
INSERT { ?state ?p ?o }
WHERE  { VALUES ?p { martialis:sourceClassification martialis:lineageTradition }
         ?state martialis:specializationOf ?res .
         ?res ?p ?o .
         FILTER NOT EXISTS { ?state ?p ?own } }
