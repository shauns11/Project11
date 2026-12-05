/*==============================================================================
    Project:    Using Git and GitHub within Stata do-files.
    Author:     Shaun Scholes
    Date:       September 2026
    Purpose:    Using Git and GitHub within Stata do-files.
    Input:      Stata commands
    Output:     Documented version control
	Location:   "C:/Git/Project11/Project11.do" 
	Run:		Stata
==============================================================================*/


*=======================================================================.
*Created remote repository (https://github.com/shauns11/Project1.git).
*This do-file initially run from desktop.
*=======================================================================.


!git config --global user.name "Shaun Scholes"
!git config --global user.email "s.scholes@ucl.ac.uk"
!git --version
cd "C:/Git/Projects"
!git clone https://github.com/shauns11/Project11.git 

***This downloads the remote repository.
***Creates a folder called Project11 in "C:/Git/Projects"

cd "C:/Git/Projects/Project11"
!git status
!echo "*.dta" >> .gitignore
!git remote -v


*Stata dataset (which we want git to ignore)
input id str20 golfer score
1 "Rory" 64
2 "Tiger" 68
3 "Morikawa" 69
4 "Hideki" 70
5 "Scheffler" 64
6 "Schauffele" 69
7 "Min-Woo" 71
8 "Spieth" 74
9 "Fleetwood" 70
10 "J.J Spaun" 70
end
save "./golfers.dta", replace

*put this do-file in the local repo.
copy "C:/Users/sscho/OneDrive/Desktop/Project11.do" "C:/Git/Projects/Project11/Project11.do", replace
erase "C:/Users/sscho/OneDrive/Desktop/Project11.do" 

!git status                           // local changes now staged.
!git add --all
!git commit -m "Commit 1"             // commit the local changes
!git push -u origin main              // push locally

!git log
!git show

local date `c(current_date)'
local time `c(current_time)'
display _newline "Run `date' at `time'"

*Changes to this do-file only.

!git add "C:/Git/Projects/Project11/Project11.do" 
!git commit -m "Commit 2" 
!git push -u origin main 

di "Project11.do finished"





























