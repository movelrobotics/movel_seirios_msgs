# One P2P leg's frozen, build-time summary: this leg's own total estimate and its full per-action
# breakdown. Published as part of P2PTaskEstimate.job_leg_summaries (see P2PTaskEstimate.msg) so a
# consumer (e.g. an analytics backend) can read one job's pickup AND place leg data together, even
# after the pickup leg has finished and the live mission state has moved on to the place leg.
#
# All fields here are fixed the moment this leg was built and never change afterward — this is an
# ESTIMATE snapshot, not a measurement of what actually happened.

uint32  leg_number      # matches P2PTaskEstimate.p2p_leg_number at the time this leg was built (1-based,
                        # increments once per new leg this node observes)
string  leg_kind        # pickup | place | rack_level | "" (unknown) -- best-effort guess from this
                        # leg's own actions (see p2p_duration_estimator's tsGoalCb()); not a guaranteed
                        # label, since there is no shared job id at the ROS level
float32 total_estimated_secs   # this leg's own total only (does not include other legs in the job)
P2PActionEstimate[] actions     # this leg's actions as built; each action's estimated_secs is fixed
                                 # and never changes -- `state`/`remaining_secs` reflect this leg's
                                 # state at the moment it was captured (mostly PENDING), not live
