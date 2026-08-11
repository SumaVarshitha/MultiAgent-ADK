gcloud storage cp -r gs://qwiklabs-gcp-04-6bf1aa73cf66-bucket/* .
export PATH=$PATH:"/home/${USER}/.local/bin"
python3 -m pip install google-adk[otel-gcp]==1.30.0 -r adk_multiagent_systems/requirements.txt
cd ~/adk_multiagent_systems
cat << EOF > parent_and_subagents/.env
GOOGLE_GENAI_USE_VERTEXAI=TRUE
GOOGLE_CLOUD_PROJECT=qwiklabs-gcp-04-6bf1aa73cf66
GOOGLE_CLOUD_LOCATION=global
MODEL=gemini-3.5-flash
EOF

cp parent_and_subagents/.env workflow_agents/.env
cd ~/adk_multiagent_systems
adk run parent_and_subagents
adk web --allow_origins "regex:https://.*\.cloudshell\.dev"
cd ~/adk_multiagent_systems
adk web --allow_origins "regex:https://.*\.cloudshell\.dev" --reload_agents
cd ~/adk_multiagent_systems
adk web --allow_origins "regex:https://.*\.cloudshell\.dev" --reload_agents
git init
git commit -m "first commit"
git add .
git init
