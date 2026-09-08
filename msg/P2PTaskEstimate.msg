# Full ETA/duration breakdown for one P2P (point-to-point / pick-and-place) task list,
# published by the p2p_duration_estimator node at /p2p_eta/breakdown, 1 Hz, while a task
# list containing a type 33 (forklift navigation) or type 82 (forklift sequence) task is
# active. Separate from the waypoint/trail duration estimator's /task_duration_ topics.

Header header
uint16  task_list_id
float32 total_estimated_secs   # THIS LEG ONLY: sum of all actions' estimated_secs at mission build
                                # time (a P2P job's pickup and place legs are two independent
                                # /task_supervisor/goal dispatches; this is scoped to whichever one
                                # is currently active/most recently built)
float32 total_remaining_secs   # THIS LEG ONLY: live sum of all actions' remaining_secs
int32   current_action_index   # index into `actions` currently ACTIVE; -1 if none yet
P2PActionEstimate[] actions

# Identity of the CURRENTLY active/most-recently-built leg (see job_leg_summaries below for a
# consumer that wants every leg of the job, not just this one). 0 / "" before any leg has ever been
# built. leg_kind is a best-effort guess (see P2PLegSummary.msg) -- not a guaranteed label.
uint32  p2p_leg_number
string  p2p_leg_kind

# Job-level fields: best-effort accumulation across every leg of the same P2P job seen so far
# (pickup [+ optional rack-level] + place) — see P2PDurationEstimator's JobState for the grouping
# heuristic and its limitations. job_total_estimated_secs only grows as each new leg's plan becomes
# known (the next leg literally does not exist, from this node's point of view, until it is
# actually dispatched) and never shrinks. job_total_remaining_secs is always exactly equal to
# total_remaining_secs above (a fully-completed leg always contributes exactly 0 remaining) — kept
# as its own explicit field for a consumer that only wants the job-level numbers, rather than
# requiring it to know that equivalence itself.
uint32  job_leg_count           # how many legs have been folded into job_total_estimated_secs so far
string  job_leg_label           # e.g. "pickup", then "pickup+place" once the place leg is known
float32 job_total_estimated_secs
float32 job_total_remaining_secs

# One entry per leg seen so far in the current job, in order (grows as each new leg is built).
# Unlike `actions` above, entries here for a COMPLETED leg are retained -- not cleared -- so a
# consumer that only reads this message once, after the job is done, can still see BOTH the
# pickup and place leg's own totals and per-action breakdowns together. Reset (cleared, then
# restarted with just the new leg) whenever a "pickup" leg begins a new job -- see
# P2PDurationEstimator::JobState. This is the field an analytics consumer wanting "job total, per-leg
# total, per-action" should read; the plain fields above remain for a consumer tracking the
# currently active leg's LIVE progress.
P2PLegSummary[] job_leg_summaries
