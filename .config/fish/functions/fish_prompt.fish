function fish_prompt
	set -l last_status $status
	set -l where (set_color yellow)'['(prompt_hostname)':'(set_color white)(prompt_pwd --full-length-dirs 4)(set_color yellow)']'
	set -l when (set_color brblack)'['(date +%H:%M:%S)']'
	set -l stat
	if test $last_status -ne 0
		set stat (set_color red)"$last_status"(set_color white)
	else
		set stat ">"
	end
	string join '' -- \e\[1m $when ' ' $where (set_color yellow) ' 󰜷 ' (set_color white)  "[$stat] " \e\[0m
end

