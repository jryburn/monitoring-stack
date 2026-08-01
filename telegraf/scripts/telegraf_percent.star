def apply(metric):
    # ---- CPU ----
    idle = metric.fields.get("cpuIdle")
    user = metric.fields.get("cpuUser")
    system = metric.fields.get("cpuSystem")

    if idle != None:
        metric.fields["cpu_used_percent"] = 100.0 - float(idle)
    if user != None:
        metric.fields["cpu_user_percent"] = float(user)
    if system != None:
        metric.fields["cpu_system_percent"] = float(system)
 
    # ---- Real memory ----
    mem_total = metric.fields.get("memTotalReal")
    mem_avail = metric.fields.get("memAvailReal")
    if mem_total != None and mem_avail != None and float(mem_total) > 0:
        metric.fields["mem_used_percent"] = ((float(mem_total) - float(mem_avail)) / float(mem_total)) * 100.0
 
    return metric
