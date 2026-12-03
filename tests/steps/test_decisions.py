"""Steps for bin/decisions: a decision log in a scratch git repository, the
script run in it as CI runs it, and what it prints."""

from __future__ import annotations

import subprocess
from pathlib import Path

import pytest
from pytest_bdd import given, parsers, scenarios, then, when

scenarios("decisions.feature")

SCRIPT = Path(__file__).resolve().parents[2] / "bin" / "decisions"
STATEMENT = (
    "In the context of a test, facing a choice, we decided for x and neglected y, to achieve z, accepting that w."
)


def git(repo, *args):
    subprocess.run(["git", *args], cwd=repo, check=True, capture_output=True)


@pytest.fixture
def repo(tmp_path):
    git(tmp_path, "init", "-q", "-b", "main")
    git(tmp_path, "config", "user.email", "test@example.com")
    git(tmp_path, "config", "user.name", "test")
    return tmp_path


def run(repo, *args):
    return subprocess.run([str(SCRIPT), *args], cwd=repo, capture_output=True, text=True)


def write_statement(repo, name, broken=""):
    date = name[:10]
    fields = {
        "date": date,
        "title": name[11:].replace("-", " ").capitalize(),
        "adr": "[0001]",
        "plan": "[first-plan]",
        "pr": "[1]",
        "decided-by": "David",
    }
    body = STATEMENT
    if broken.startswith("without an ADR"):
        del fields["adr"]
    elif broken.startswith("without "):
        body = body.replace(broken.split('"')[1], "and then")
    elif broken.startswith("linking ADR "):
        fields["adr"] = f"[{broken.split()[-1]}]"
    elif broken.startswith("linking the plan "):
        fields["plan"] = f"[{broken.split()[-1]}]"
    elif broken.startswith("dated "):
        fields["date"] = broken.split()[-1]
    elif broken.startswith("with the field "):
        fields[broken.split()[-1]] = "someone"
    front = "\n".join(f"{k}: {v}" for k, v in fields.items())
    (repo / "docs/decisions/y" / f"{name}.md").write_text(f"---\n{front}\n---\n\n{body}\n")


@given(parsers.parse("a decision log with ADR 0001 and the plan {plan}"))
def decision_log(repo, plan):
    root = repo / "docs/decisions"
    for folder in ("y", "adr", "plans"):
        (root / folder).mkdir(parents=True)
    (root / "adr/0001-a-choice.md").write_text("# A choice\n")
    (root / f"plans/{plan}.md").write_text("# The first plan\n")
    (repo / "code.py").write_text("x = 1\n")


@given(parsers.re(r"a Y-statement (?P<name>[\w-]+)(, (?P<broken>(?!committed).+))?$"))
def statement(repo, name, broken):
    write_statement(repo, name, broken or "")


@given(parsers.parse("a Y-statement {name}, committed on the base branch"))
def committed_statement(repo, name):
    write_statement(repo, name)
    git(repo, "add", "-A")
    git(repo, "commit", "-q", "-m", "base")
    git(repo, "checkout", "-q", "-b", "change")


@given(parsers.parse("a pull request that {change}"))
def pull_request(repo, change):
    if change == "changes only code":
        (repo / "code.py").write_text("x = 2\n")
    elif change == "edits the existing statement":
        path = next((repo / "docs/decisions/y").glob("*.md"))
        path.write_text(path.read_text().replace("Pick", "Choose"))
    else:
        write_statement(repo, change.split()[-1])
    git(repo, "add", "-A")
    git(repo, "commit", "-q", "-m", "change")


@given("the timeline is written")
@when("the timeline is written")
def write_timeline(repo):
    done = run(repo, "timeline")
    assert done.returncode == 0, done.stderr


@when("the log is checked", target_fixture="result")
def check(repo):
    return run(repo, "check")


@when("the guard compares the pull request with its base", target_fixture="result")
def guard(repo):
    return run(repo, "require-new", "main")


@then("the check passes")
@then(parsers.parse("the guard passes"))
def passes(result):
    assert result.returncode == 0, result.stderr


@then(parsers.parse('the check fails, saying "{why}"'))
@then(parsers.parse('the guard fails, saying "{why}"'))
def fails(result, why):
    assert result.returncode == 1
    assert why in result.stderr, result.stderr


@then(parsers.parse('the timeline lists "{title}" under {date}, linking ADR 0001 and the plan {plan}'))
def lists(repo, title, date, plan):
    text = (repo / "docs/decisions/TIMELINE.md").read_text()
    day = text.split(f"## {date}\n", 1)[1].split("\n## ", 1)[0]
    assert f"[{title}](y/{date}-" in day
    assert "(adr/0001-a-choice.md)" in day
    assert f"(plans/{plan}.md)" in day
