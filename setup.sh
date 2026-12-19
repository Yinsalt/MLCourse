#!/usr/bin/env bash
set -euo pipefail

if [ -z "${VIRTUAL_ENV:-}" ]; then
    echo "No virtual environment is active."
    echo "Activate it first, e.g.: source ~/venvs/course/bin/activate"
    exit 1
fi

if ! command -v git >/dev/null 2>&1; then
    echo "git is not installed. Install it with: sudo apt install git"
    exit 1
fi

REPOS=(
    "Computer-Vision"
    "Reinforcement-Learning"
    "Timeseries-and-Finance"
    "LLM-Engineering"
)

echo "Repositories go into: $(pwd)"
for repo in "${REPOS[@]}"; do
    if [ -d "$repo" ]; then
        echo "$repo already exists, skipping clone."
    else
        echo "Cloning $repo ..."
        git clone "https://github.com/Yinsalt/$repo.git"
    fi
done

echo "Using Python: $(command -v python)"
python -m pip install --upgrade pip

echo "Installing PyTorch ..."
python -m pip install torch torchvision

echo "Part 1: Computer Vision ..."
python -m pip install numpy scipy matplotlib pillow scikit-learn lpips

echo "Part 2: Reinforcement Learning ..."
python -m pip install "gymnasium[classic-control,toy-text,box2d,mujoco,atari]" ale-py tensorboard

echo "Part 3: Time Series ..."
python -m pip install pandas statsmodels prophet chronos-forecasting

echo "Part 4: LLM Engineering ..."
python -m pip install openai python-dotenv gradio reflex ollama sentence-transformers pymupdf4llm "psycopg[binary]" pgvector

echo "Jupyter ..."
python -m pip install ipython jupyter ipykernel

echo ""
echo "Done. Installed into: $VIRTUAL_ENV"
python -c "import torch; print('PyTorch', torch.__version__, '| CUDA available:', torch.cuda.is_available())"
