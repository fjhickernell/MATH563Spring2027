# MATH 563 Spring 2027 Plan

## Purpose and References

Build a coherent Mathematical Statistics course using the current HickernellAcademicLib course-site family. MATH 563 Spring 2026 supplies the MATH 563 content model; MATH 565 Fall 2026 supplies the more recent infrastructure and teaching workflow model.

Develop general teaching improvements in the active course's `classlib/` checkout. Keep course-specific work in the two Spring 2027 repositories. At Checkpoint, publish reusable changes through the canonical HickernellAcademicLib checkout before advancing course pins. Prior courses, SharedConfigs, GitTracked, and other canonical libraries serve as read-only references.

## Architecture

Use a root Quarto website, an independent RevealJS slide project, course-specific pages and assets, and the pinned `classlib` dependency. Render both projects and assemble slides beneath the website output. Keep schedules and assessment policies semester-specific; never carry forward old Canvas identifiers, staffing, deadlines, or private assessments.

HickernellAcademicLib at `classlib/`, HickernellTestArchive at `assets/tests/archive/`, and QMCSoftware/QMCPy at `qmcpy/` are pinned dependencies. Keep the test archive and QMCPy read-only. Use `git submodule status` to check their initialized revisions against the recorded Git pins.

## Development Direction

First confirm course scope and semester logistics, then develop a representative deck and notebook before expanding the remaining units. MATH 574 emphasizes Bayesian computation and Monte Carlo methods; Gaussian processes remain optional pending an instructor decision.

Private assessments use the shared fh-exam workflow in a separate private workspace. Public assessment release follows the global grading-complete boundary.

## Storage Boundary

`~/SoftwareRepositories/MATH563Spring2027` is the canonical public-source repository. The corresponding OneDrive Spring 2027 folder is private and is not a Git repository.

## Schedule

Banner confirms Tuesday and Thursday meetings for MATH 563-02, 10:00–11:15 AM Central, and MATH 574-01, 11:25 AM–12:40 PM Central. Both rooms are to be announced. The official Illinois Tech calendar gives Spring Break March 15–20 and the examination period May 3–8. Add topic and material links as coverage becomes clear.

## Course Projects

Both courses retain the Spring 2026 MATH 563 project structure and assessment form. Topics are due February 12 and sign-ups March 26. Separate presentation sessions run April 19–21 outside regular meetings. Verify the course-specific submission forms, approval lists, and presentation schedules before release.

## End-of-Fall Transition

The December transition carried the relevant Fall 2026 practices into [the Spring author workflow](AUTHOR_WORKFLOW.md). Use the current Spring course's targets and verified policies for publication and lecture pacing. Keep public sources in SoftwareRepositories and private course records in OneDrive. The Fall repositories remain read-only references for Spring preparation.
