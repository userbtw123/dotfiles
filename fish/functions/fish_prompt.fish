function fish_prompt
  set_color --bold brcyan
  echo -n (basename (prompt_pwd))

  echo -n " → "
  set_color normal
end
