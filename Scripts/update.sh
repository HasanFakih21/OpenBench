set -e

git switch master
git fetch origin

git branch "backup/pre-rebase-$(date +%Y%m%d-%H%M%S)"

git reset --keep origin/master

source .venv/bin/activate
set -a
source <(sudo cat /etc/openbench.env)
set +a

pip install -r requirements.txt
python3 manage.py check --settings=OpenSite.settings_prod
python3 manage.py migrate --settings=OpenSite.settings_prod
python3 manage.py collectstatic --noinput --settings=OpenSite.settings_prod
sudo systemctl restart openbench-gunicorn