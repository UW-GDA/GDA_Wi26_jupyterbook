# Weekly Procedures for Instructor

## Prepare solutions notebook
* Master notebook with all code, markdown
* Use a '*_solutions.ipynb' filename

## Prepare student notebook
* Manually duplicate the solutions notebook and rename, removing '_solutions'
* Delete desired code or output

*Note: More sophisticated approaches can use tags to programatically remove code*

## Prepare a new "starter code" repository in the GDA organization
1. Click green "New" button to create new repo
1. Fill in details:
    * Repository name: 02_Python_Core_Packages
    * Private 
    * Initialize with README.md
    * Add .gitignore for Python
1. Go to Settings and select checkbox for "Template repository"
1. Clone the repo to local or Jupyterhub (wherever student notebook was prepared)
1. Add the student notebook(s), sample data, and any other relevant files
    1. git add, commit, push
1. Optional: update README.md with relevant instructions

## Create the student assignment repositories
GitHub Classroom shut down on August 28, 2026. The script [`create_assignment_repos.sh`](scripts/create_assignment_repos.sh) does what Classroom did for this course. It needs the GitHub CLI (`gh`), signed in as an organization owner, and the roster CSV file described in [Initial Setup](instructor_initial_setup.md).
1. Run the script with the starter code repo name:
    * `INSTRUCTOR_TEAM=wYYYY_instructors ./create_assignment_repos.sh UW-GDA 02_Python_Core_Packages roster.csv`
1. For each student, this creates a private repo `02_Python_Core_Packages-username` from the template and gives the student write access (not admin). Students who have not joined the organization yet get an email invitation to the repo instead, so run `add_students.sh` first.
1. It also creates a `feedback` branch at the starter code commit and opens a pull request named "Feedback" from the default branch into `feedback`. The pull request shows everything the student changes, and ReviewNB uses it for review.
1. Students who already have a repo for the assignment are skipped, so you can run the script again when students are added to the roster

## Create Canvas assignment
#### First Week
* Type: Assignment
* Name: 02_Python_Core_Packages
* Due: midnight on the following Friday
* Points: 20
* More Options:
> Your assignment repo is https://github.com/UW-GDA/02_Python_Core_Packages-USERNAME, where USERNAME is your Github username. When completed, submit the url to your repo here on canvas.
    * Submission Type: Online, Website URL
* Save and Publish

#### Subsequent Weeks
* Duplicate previous assignment
    * Update Name
    * Update the assignment repo url
    * Update Due Date

## Post to Slack
* Create new channel: 02_Python_Core_Packages
* Post the assignment repo url (https://github.com/UW-GDA/02_Python_Core_Packages-USERNAME)
* Post link to Canvas assignment for submission

#### Optional: Updating assignment repo
* If you discover errors or need to update the assignment materials after distribution...
* Can be messy with Jupyter notebooks, after students start modifying the assignment notebook, especially if they are new to git
* If updates are absolutely needed, students can do the following:
    * `git remote add upstream https://github.com/UW-GDA/02_Python_Core_Packages`
    * `git pull upstream master`

## Teach it!
During class:  
* Open slack channel
* Open terminal on Jupyterhub, cd to `~/labs` subdirectory
* `git clone` the starter code repo (or your own assignment repo, if you added yourself to the roster)
* From file browser, open the relevant notebook(s)
* Work through interactive examples
* Optional: preserve interactive demo
    * Clean up and `git commit` the notebooks
    * `git push` to preserve in the starter code repo

# Grading
### Canvas
* Open Canvas SpeedGrader
* Sort by time of submission
* Click on url pointing to student's Github repo (opens new browser tab)
* Optional: quickly view rendered notebook in Github to make sure figures are properly included (`%matplotlib inline` before submission)
    * If not, send message on Slack

### Github
** Note: `create_assignment_repos.sh` creates the feedback branch and pull request. These steps are only needed for a repo that doesn't have them. **
* Github Pull Request workflow:
    * If feedback branch does not exist:
        * Click on "commits" header
        * Find the last instructor commit (before students modified), click on the `<>` icon next to the github hash (e.g., "f2aca22") to browse files at that commit
        * Create a new "feedback" branch
            * Click on button that says "Tree: f2aca22c94"
            * In dropdown, type "feedback" and hit enter
    * Create a new Pull Request:
        * Click "New pull request" button
        * Under "base:" select the new "feedback" branch
        * Under "compare:" select master branch
        * Should create new dialog
        * Enter "Feedback" in the title (may need to replace existing commit message)
        * Click green "Create pull request" button
* Once the Pull Request has been created
    * Wait a few seconds, and the review-notebook-app bot should add a new cell in the Conversation with a purple button for ReviewNB
        * Click that to open in ReviewNB, see instructions below
    * Can add general comments in the PR discussion

### ReviewNB (https://www.reviewnb.com/)
* With the Pull Request open in ReviewNB, click the Changes tab
* This will render the original notebook on the left, and the student's updated notebook on the right, with new code or output highlighted in green
* To comment on a particular cell/output, hover the mouse, then click the `+` icon to the left of the cell
    * Can enter text as you would on Github, with markdown and other formatting
    * Click the green button to save the comment
* When review is finished, click to 

### Canvas
* Add final grade in SpeedGrader
* Respond to any Canvas comments

## Post solutions notebook to Github solutions repo
* Push the completed notebook with instructor solutions

## Send Slack message
* Let student's know grading is done, and provide link to solutions notebook
* Remind students about weekly procedures and ask them to merge the feedback PR when finished
