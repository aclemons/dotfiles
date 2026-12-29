# Firejail profile for copilot
# Description: Agentic coding tool from Github
# Based on on /etc/firejail/claude.profile.
quiet
# Persistent local customizations
include copilot.local
# Persistent global definitions
include globals.local

noblacklist ${HOME}/.copilot

mkdir ${HOME}/.copilot
whitelist ${HOME}/.copilot
include whitelist-common.inc

# Redirect
include llm-agent-common.profile
