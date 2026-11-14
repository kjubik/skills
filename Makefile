.PHONY: skill link update

# Usage: make skill my-skill
# Second goal is taken as the skill name; a no-op rule stops make building it.
ifeq (skill,$(firstword $(MAKECMDGOALS)))
  name := $(word 2,$(MAKECMDGOALS))
  ifneq ($(name),)
    $(eval $(name):;@:)
  endif
endif

CLAUDE_SKILLS_DIR ?= $(HOME)/.claude/skills

skill:
	@test -n "$(name)" || { echo "usage: make skill <skill-name>"; exit 1; }
	@test ! -e "skills/$(name)" || { echo "skills/$(name) already exists"; exit 1; }
	@test ! -e "$(CLAUDE_SKILLS_DIR)/$(name)" -a ! -L "$(CLAUDE_SKILLS_DIR)/$(name)" || { echo "$(CLAUDE_SKILLS_DIR)/$(name) already exists"; exit 1; }
	@mkdir -p "skills/$(name)"
	@title=$$(echo "$(name)" | sed -E 's/(^|-)(.)/\1\U\2/g; s/-/ /g'); \
	printf '%s\n' \
		'---' \
		'name: $(name)' \
		'description: TODO' \
		'disable-model-invocation: true' \
		'---' \
		'' \
		"# $$title" > "skills/$(name)/SKILL.md"
	@mkdir -p "$(CLAUDE_SKILLS_DIR)"
	@ln -s "$(CURDIR)/skills/$(name)" "$(CLAUDE_SKILLS_DIR)/$(name)"
	@echo "created skills/$(name), linked at $(CLAUDE_SKILLS_DIR)/$(name)"

# Usage: make link
# Symlink every skills/* directory into $(CLAUDE_SKILLS_DIR); existing entries are left alone.
link:
	@mkdir -p "$(CLAUDE_SKILLS_DIR)"
	@for dir in "$(CURDIR)"/skills/*/; do \
		name=$$(basename "$$dir"); \
		target="$(CLAUDE_SKILLS_DIR)/$$name"; \
		if [ -L "$$target" ] && [ "$$(readlink "$$target")" = "$(CURDIR)/skills/$$name" ]; then \
			echo "ok      $$name"; \
		elif [ -e "$$target" ] || [ -L "$$target" ]; then \
			echo "skipped $$name ($$target exists)" >&2; \
		else \
			ln -s "$(CURDIR)/skills/$$name" "$$target" && echo "linked  $$name"; \
		fi; \
	done

# Usage: make update
# Fast-forward from origin, then link any newly added skills.
update:
	@git pull --ff-only
	@$(MAKE) --no-print-directory link
