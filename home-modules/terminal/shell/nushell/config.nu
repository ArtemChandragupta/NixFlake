let carapace_completer = { |spans| carapace $spans.0 nushell $spans | from json }

$env.config = {
  show_banner: false,
  table: {mode: single},
  completions: {
    case_sensitive: false,
    quick: true,
    partial: true,
    algorithm: "fuzzy",
    external: {
      enable: true
      max_results: 100
      completer: $carapace_completer
    }
  }
}

# yazi wrapper: run yazi in its own cwd, so deleting the shell's current
# directory inside yazi does not leave nushell with a dead PWD.
def --env y [...args] {
  let tmp = (mktemp -t "yazi-cwd.XXXXX")
  let old = $env.PWD
  let oldpwd = ($env.OLDPWD? | default "")
  cd /
  # --chdir puts yazi in the original directory; PWD must match it too.
  ^env --chdir $old $"PWD=($old)" yazi ...$args --cwd-file $tmp
  let cwd = (open $tmp | str trim)
  if ($cwd != "") and ($cwd | path exists) {
    cd $cwd
  } else if ($old | path exists) {
    cd $old
  } else {
    cd /
  }
  if $oldpwd != "" {
    $env.OLDPWD = $oldpwd
  }
  rm -fp $tmp
}

alias "н" = y
