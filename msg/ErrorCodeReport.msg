# Error code report sent by RNS nodes (and external hardware nodes) to rns_error_code_manager.
# Codes come from rns_error_code_manager/error_codes.h (ROSxxyy / BOTxxyy).
uint8 CLEAR=0        # the error with `code` is no longer active
uint8 RAISE=1        # the error with `code` happened / is active
uint8 TASK_START=2   # a new task list started: drop event codes and task-scoped codes (`code` unused)
uint8 TASK_END=3     # a task ended: drop task-scoped codes (`code` unused)

Header header
string code      # e.g. "ROS0201"
uint8 action     # CLEAR, RAISE, TASK_START or TASK_END
string source    # reporting node / handler name
string detail    # optional free text, logged only (not sent to FMS)
