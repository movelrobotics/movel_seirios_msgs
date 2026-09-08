# Estimated duration of a single action within a P2P (point-to-point / pick-and-place)
# task list, published by the p2p_duration_estimator node (movel_task_duration_estimator
# package). An "action" is either a whole task (e.g. a type 33 forklift navigation leg,
# or a type 81 custom fork/rack service) or a single step inside a type 82
# forklift_sequence_handler payload (spot_turn, reverse, forward, docking, parking).

uint8 STATE_PENDING = 0 # not started yet
uint8 STATE_ACTIVE  = 1 # currently executing
uint8 STATE_DONE    = 2 # completed
uint8 STATE_SKIPPED = 3 # skipped (disabled step, value==0, or already at goal)
uint8 STATE_FAILED  = 4 # step/task reported failure

uint16  task_index      # index of the parent task inside the TaskList.tasks array
uint8   task_type       # movel_seirios_msgs/Task.type of the parent task
int32   step_index      # index inside the parent task's payload["steps"] array;
                        # -1 when the action is not a step (e.g. task 33, task 81,
                        # or a pre/post service such as pre_lift)
string  action          # navigate | spot_turn | reverse | forward | docking | parking |
                        # fork_service | pre_lift | post_service
string  detail          # extra context, e.g. docking/parking type ("pallet"/"pose"),
                        # or the custom service name for fork_service ("/rack_lv_2")

float32 estimated_secs  # duration estimated for this action when the mission was built
float32 remaining_secs  # live remaining seconds; equals estimated_secs while PENDING

uint8   state
string  method          # graph_route | planner_fallback | straight_line | trapezoid |
                         # geometric_overhead | config
