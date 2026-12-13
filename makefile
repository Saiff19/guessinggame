.PHONY: README.md

README.md: guessinggame.sh
	@printf '# Guessing Game\n\n' > $@
	@printf 'Run `bash guessinggame.sh` and guess the number of regular files in the current directory. Hidden files count. Directories and symbolic links do not.\n\n' >> $@
	@printf 'Built with `make` on %s.\n\n' "$$(date -u '+%Y-%m-%d %H:%M:%S UTC')" >> $@
	@printf 'Lines in `guessinggame.sh` — %s\n' "$$(wc -l < $< | tr -d ' ')" >> $@
