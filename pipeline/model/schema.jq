# Raw LinkML JSON Schema + the model ($m, slurped) -> the closed authoring schema.
# A required list must not be empty (the emitter leaves minItems out), nor a language map.
def nonempty: (.required // []) as $r
  | if .properties then .properties |= with_entries(
      if (.key as $k | $r | index($k)) and .value.type == "array" then .value.minItems = 1 else . end)
    else . end;
$m[0] as $m |
[$m.classes | to_entries[] | select(.value.mixin) | .key] as $mixins
| nonempty
| .["$defs"] |= (with_entries(select(.key as $k | $mixins | index($k) | not) | .value |= nonempty)
    | if has("LanguageMap") then .LanguageMap = {type: "object", minProperties: 1, additionalProperties:
        {anyOf: [{type: "string", minLength: 1}, {type: "array", minItems: 1, items: {type: "string", minLength: 1}}]}} else . end)
| .["$id"] = "https://martial.is/schemas/\($slug).schema.json"
| {"$comment": $note} + .
