# Initial Setup for Instructor

We use multiple platforms during this course, which required some prep before the quarter started.

## Slack
### Create a new Slack workspace
1. Go to https://slack.com/create
1. Recommend naming with course name and year:
    * Geospatial Data Analysis: W2020
    * In settings, scroll down to "Workspace Name & URL" and update to uwgda2020.slack.com
1. Optional: add a unique icon (useful if you are logged into many workspaces on Desktop app)
1. For a 10-week course with ~15 students, the free plan was sufficient. For larger classes, you might hit the 10K message limit during the quarter, in which case, some early messages will not longer be visible.

### Set up workspace
1. Add private `#admin` channel for TAs, IT staff
1. Add public `#it_help` channel for students to get help with Jupyter issues
1. Add public `#project` channel for discussion of student projects (will see more activity later in quarter)
1. Limit permissions on the `#general` channel so only admins and specific users can post
1. On the `#general` channel, post a new welcome message and create a quick-reference list of links to the various resources that will be used throughout the course (Jupyterhub url, Github Organization url, etc.).  
   * Pin this by clicking the three dots in upper right corner o fthe message and selecting "Pin to channel".  
   * Add a note that students can always find this list by clicking the Pin icon near top of the channel.
1. Review and modify additional workspace settings and configuration on the Slack website
1. Can use "Manage members" to set TAs or other course admin to "Workspace Admin" if desired.

### Invite students
1. Can do this with list of email addresses or click the "Get an invite link to share" and send to email list
1. Set default channels to join (add the new channels you created above)

## Github
If you don't already have a Github account, create one: https://help.github.com/en/github/getting-started-with-github/signing-up-for-a-new-github-account

## Github Organization
### Create a new Organization
1. Click the + icon in upper right hand corner of Github landing page after logging in.
1. Choose the "Free" option (can sign up for edu account later)
1. Use a simple name for the Organization (e.g., "UW-GDA")
1. Select "My personal account" so you can maintain control over the Organization

#### Invite members
1. Students will create accounts and send you their github usernames
1. Make a roster CSV file with a header line and the Github username in the first column (see [`roster_example.csv`](scripts/roster_example.csv))
1. After creating the teams (below), run [`add_students.sh`](scripts/add_students.sh) to add each student to the student team. Students who are not yet in the organization get an email invitation to join it.
    * `./add_students.sh UW-GDA wYYYY_students roster.csv`
    * The script prints "pending" for each student who hasn't accepted the invitation yet. Run it again to check.

### Settings
1. Base permissions -> None
1. Repostory creation -> enable Private

### Create teams
These will have different priveleges, and can be selectively assigned to repos in the Organization
1. Admin team: "wYYYY_admin"
1. Instructor team: "wYYYY_instructors"
1. Student team: "wYYYY_students"

#### Solutions repo
1. Create a Private repo called "gda_course_YYYY_solutions", where you will post solutions each week for student review
1. Go to "Settings" tab (upper right) and "Manage access"
1. Add teams:
  * instructor team with role "Write"
  * admin team with role "Maintain"
  * student team with role "Read"

## Assignment scripts (replacing Github Classroom)
GitHub Classroom shut down on August 28, 2026. The course used it to add students to the organization, create a private repo per student for each assignment, and open a feedback pull request in each repo. The scripts in [`scripts/`](https://github.com/UW-GDA/GDA_Wi26_jupyterbook/tree/main/book/resources/instructors/scripts) do the same:
* [`add_students.sh`](scripts/add_students.sh): adds the students on the roster to the student team, inviting them to the organization if needed
* [`create_assignment_repos.sh`](scripts/create_assignment_repos.sh): creates each student's repo for an assignment, with the feedback branch and pull request (see [Weekly Workflow](instructor_weekly_workflow.md))

Setup:
1. Install the GitHub CLI (https://cli.github.com) and run `gh auth login` with an account that is an owner of the Github Organization
1. TAs who run the scripts also need to be owners of the Github Organization
1. Keep the roster CSV file out of public repos, since it pairs student names with Github usernames

## Jupyterhub
See Initial Setup section in general [Jupyter Notes](../jupyter.md)

## ReviewNB
* https://github.com/marketplace/review-notebook-app
* Install in Github Organization
