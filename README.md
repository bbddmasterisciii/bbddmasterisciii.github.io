# Databases, SQL and Python

Los autores de este repositorio han tomado como base los fuentes del trabajo <https://swcarpentry.github.io/sql-novice-survey/>.


[![Create a Slack Account with us](https://img.shields.io/badge/Create_Slack_Account-The_Carpentries-071159.svg)](https://swc-slack-invite.herokuapp.com/) 
 [![Slack Status](https://img.shields.io/badge/Slack_Channel-swc--sql-E01563.svg)](https://swcarpentry.slack.com/messages/C9X3YNVNY) 


## sql-novice-survey

An introduction to databases and SQL using Antarctic survey data.
Please see <https://swcarpentry.github.io/sql-novice-survey/> for a rendered version of this material,
[the lesson template documentation][lesson-example]
for instructions on formatting, building, and submitting material,
or run `make` in this directory for a list of helpful commands.

Maintainer(s):

* [Rémi Rampin](https://carpentries.org/instructors/#remram44)
* [Henry Senyondo](https://carpentries.org/instructors/#henrykironde)
* [Jane Wyngaard](https://github.com/r4space)

[lesson-example]: https://carpentries.github.io/lesson-example/


## Run the website locally

You can preview the Jekyll website locally without publishing changes to GitHub Pages.

**Requirements:** Ruby 3.x and Bundler.

1. Install the dependencies:
    ```bash
    bundle install
    ```

2. Check the local configuration in `_config.yml`. If necessary, temporarily update the repository settings to match your local GitHub repository.
    ```yaml
    # Please don't change it: <USERNAME>/<PROJECT> is correct.
    # repository: <USERNAME>/<PROJECT>
    repository: bbddmasterisciii/bbddmasterisciii.github.io
    ```
    **Do not commit this temporary configuration change**; restore the original file before committing or pushing changes.

3. Start the local Jekyll server:
    ```bash
    bundle exec jekyll serve --livereload
    ```

4. Open [http://localhost:4000](http://localhost:4000) in your browser. The page will automatically reload when you modify the website files.

All changes can be previewed locally without committing or pushing anything to the remote repository.
