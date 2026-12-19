Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681951;
	b=nWCD4E1Bz9yOOQVDAmLg1bpFJ+BwelPLeg2EZ9MHg/nU7JQt3bqZd4paGaqr3U1fUoy5
	 fAmemNuc/RmE5+Cm5WA8fFObyVUOl9Umma5E8szdGqKHY3PvGJx85EwTEpljRroP2oQSO
	 SKWMwORNtfsu6Rs35X+GKRSWnnRFqogDU/16PWXTRdy+0JSuvSRo+j7oyQpc/KR/CJpaU
	 2jeRNbFZRCEZoiptn/sgpblWNdBcAiXD3m4MnCoDWa4i/1Eo/RYeFCcf+ktIAqHIz6qDH
	 GpOL72obBUreCEHZABNKNN3wQ/PyezmQGgKKj7Ia9ncniJvzh3aLvqZXSY/xi33EhEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681951;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=mTUxhgZtgJhvDpHbY3P1nZicihLhDZVxQZ5bGyQw0Qg=;
	b=lO3EQ9hZC2xMdTo11uXDSUGI+WOPGOUUvaOcSEvpZXJDl3PfnJrgsMZVOQ/O/3ImESsu
	 W64xUFkhpsN9MbH0n3Oy3nLxWsPkFl69yqT6Gp1weuPdIltMOVkvSti2tVwRpV5C6Nwqk
	 eeJzmRmccG4EFJjQCWH0qX9puFvKiTSdpVRDJ4VTUwqpe8VUEJAeu5lRUdzQ+xNizHful
	 fHGITlz2IZlGGN+4d57k8S2DC+gy9G9FyGzJEnKlVYSxlARwvsbLtlruXZH554HFB7wDu
	 YyuK4GMgBxvSjG3E+t0KOCQT8cQJWOEnFa7pLfTWeZwMqL/Q0jJHz6rNzQcfMGJaPcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sd1YnzNY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF9F60A380B;
	Sat, 19 Dec 2026 12:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sd1YnzNY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACD531F000D9;
	Sat, 19 Dec 2026 12:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681951;
	bh=mTUxhgZtgJhvDpHbY3P1nZicihLhDZVxQZ5bGyQw0Qg=;
	h=Date:From:To:Cc:Subject:References;
	b=Sd1YnzNYUcT0NsofFV0WuZbAHKQh/zFa4PNrHObcFNbej100hcXyUGE7ePTRbcuaU
	 Rl8UaIovEVYJtugLHXs1IMpXV5BPlPJ/Tb3Nx72lBm9ec4vijujDw1ijq3+4aRl7p7
	 0p8ot2witd/CyyPUYaWguZwybjMZwTasQQLzKGHVjVggLr9GR7jex6YGvhEmmLq2vk
	 8MtZ9yVPco49NJswjQBHnSZX5xUOxn6JrtnpMNXrLMhul2IvLZSpc7+6JKgjH/B9LU
	 cEcdE0TfQ05Wvn38gppzYIhuz29LxFle6L8CjKcajTR2qcg5D3ssQjqg+a8wPIH7z/
	 LiiT+KU7UwN6g==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetCB-00000006MnU-0EYv;
	Sat, 19 Dec 2026 07:05:51 -0500
Message-ID: <20261219120550.879242150@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:35 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 stable@vger.kernel.org
Subject: [for-next][PATCH 11/16] tracing/eprobe: Handle trace_event_trigger_enable_disable() failure
 in enable_eprobe()
References: <20261219120524.122461600@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

enable_eprobe() links the new eprobe trigger onto the target event's
file->triggers list and ignores the return value of
trace_event_trigger_enable_disable(file, 1). If registering the target
event fails (for example with -ENOMEM, -EBUSY, or -ENOENT), enable_eprobe()
still returns 0 and leaves the eprobe enabled while the target event is not
registered; subsequently disabling the eprobe then calls
trace_event_trigger_enable_disable(file, 0) and underflows tm_ref and
sm_ref.

Reproducer (with CONFIG_FAULT_INJECTION=y, CONFIG_FAILSLAB=y,
CONFIG_FAULT_INJECTION_DEBUG_FS=y, and
CONFIG_FAULT_INJECTION_STACKTRACE_FILTER=y):

  read start end <<EOF
  $(awk '$2 ~ /^[tT]$/' /proc/kallsyms | sort | awk '
    $3 == "trace_event_trigger_enable_disable" { s = $1; next }
    s && $1 != s { print "0x" s, "0x" $1; exit }
  ')
  EOF
  echo $start > /sys/kernel/debug/failslab/require-start
  echo $end   > /sys/kernel/debug/failslab/require-end
  echo N      > /sys/kernel/debug/failslab/ignore-gfp-wait
  cd /sys/kernel/tracing
  echo 'e:eprobes/ep_sched sched.sched_switch' >> dynamic_events
  (echo 1 > /proc/self/fail-nth; echo 1 > events/eprobes/ep_sched/enable)
  echo "rc=$? ep=$(cat events/eprobes/ep_sched/enable) \
    tp=$(cat events/sched/sched_switch/enable)"

Before:
  dmesg logs "event trace: Could not enable event sched_switch",
  yet `echo 1 > events/eprobes/ep_sched/enable` returns 0 and prints:
    rc=0 ep=1 tp=0

Expected:
  `echo 1 > events/eprobes/ep_sched/enable` fails with -ENOMEM, dmesg
  logs "event trace: Could not enable event ep_sched", and it prints:
    rc=1 ep=0 tp=0

Check the return value of trace_event_trigger_enable_disable() in
enable_eprobe(), unlink and free the trigger on error, and factor out the
cleanup shared with disable_eprobe() into free_eprobe_trigger().

Cc: stable@vger.kernel.org
Fixes: 7491e2c44278 ("tracing: Add a probe that attaches to trace events")
Link: https://patch.msgid.link/20261217011654.75655-7-mhiramat@kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_eprobe.c | 33 ++++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index f65393fb1c10..128a9e8fc6ee 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -575,12 +575,27 @@ new_eprobe_trigger(struct trace_eprobe *ep, struct trace_event_file *file)
 	return ERR_PTR(ret);
 }
 
+static void free_eprobe_trigger(struct event_trigger_data *trigger)
+{
+	struct event_filter *filter;
+
+	/* Make sure nothing is using the edata or trigger */
+	tracepoint_synchronize_unregister();
+
+	filter = rcu_access_pointer(trigger->filter);
+	if (filter)
+		free_event_filter(filter);
+	kfree(trigger->private_data);
+	kfree(trigger);
+}
+
 static int enable_eprobe(struct trace_eprobe *ep,
 			 struct trace_event_file *eprobe_file)
 {
 	struct event_trigger_data *trigger;
 	struct trace_event_file *file;
 	struct trace_array *tr = eprobe_file->tr;
+	int ret;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
 	if (!file)
@@ -591,7 +606,12 @@ static int enable_eprobe(struct trace_eprobe *ep,
 
 	list_add_tail_rcu(&trigger->list, &file->triggers);
 
-	trace_event_trigger_enable_disable(file, 1);
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret < 0) {
+		list_del_rcu(&trigger->list);
+		free_eprobe_trigger(trigger);
+		return ret;
+	}
 	update_cond_flag(file);
 
 	return 0;
@@ -606,7 +626,6 @@ static int disable_eprobe(struct trace_eprobe *ep,
 {
 	struct event_trigger_data *trigger = NULL, *iter;
 	struct trace_event_file *file;
-	struct event_filter *filter;
 	struct eprobe_data *edata;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
@@ -630,15 +649,7 @@ static int disable_eprobe(struct trace_eprobe *ep,
 	trace_event_trigger_enable_disable(file, 0);
 	update_cond_flag(file);
 
-	/* Make sure nothing is using the edata or trigger */
-	tracepoint_synchronize_unregister();
-
-	filter = rcu_access_pointer(trigger->filter);
-
-	if (filter)
-		free_event_filter(filter);
-	kfree(edata);
-	kfree(trigger);
+	free_eprobe_trigger(trigger);
 
 	return 0;
 }
-- 
2.53.0
