Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681951;
	b=npuX36/yp4oEYaha+rUrRwAbTHW32xJmZ/X4vk8/Oy4oAJ6wbxd9Y/ZIfxIqRielSvl+
	 uWa+j6/oOtOw+xqhpAjQgzY64U/iu6y3CuUCErAohs2YtrFdaWWIs8eLosxkLuZe7i1jw
	 88gKhGNwio6DLmo5iLqAmhuWPmPSI+LLCKUbwaJcwITInVuydH/ciAZiY9EqSP3DU+IRn
	 vLZCCs2QnqleppIkFj916KHBiqjj88IUBOgXpP1QexwvdYrmNqSIggOPTHo5xoLSMrXy0
	 MVLIlxoVN8p+b5T1ESk4KPZWI9OQnzdE3jocDEXafARkboZDpyohRpsyEohMFN6catQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681951;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=PFr8UY7jYvB+6F3XnVYrQsMyng7Ld13bGwVJNsT6Dj8=;
	b=zuIa6yP4uK+WDzu1elW+8O4tiyVkTqNMiYqX8czxJy97I2HOgYrYJUfSggh/PjmBKG6s
	 bBKJ6LkgdOG2mF8KDmq7zJrzcBMgFF9yi8KG/0dL7QJ7TwaeK7a17BEpwUYsJWE3qFIqq
	 iofimVpvgkg031JTb/XGOD6tEoaX5i7niOuCNt6GoRvPBk5DX+vciL8VSc+jk8/csOhF7
	 IuPGw7we2s3wlQBTyGPIU97Lk5FaLyd3F11MuWV4UtrCxxzs9MvO47EY4mNN3TdTHtuFs
	 Y/JPf78a9bljtrygDWG2UwM/YZY0r8rK9O80ESBxfOh+vjah1csJnbTsq4PfTz7NI9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMLWrmZF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464E960A262C;
	Sat, 19 Dec 2026 12:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMLWrmZF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D9D1F000DB;
	Sat, 19 Dec 2026 12:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681951;
	bh=PFr8UY7jYvB+6F3XnVYrQsMyng7Ld13bGwVJNsT6Dj8=;
	h=Date:From:To:Cc:Subject:References;
	b=kMLWrmZFP/0Y8MYv6KHM5F55xM5HPg0EuhY6nI2RI553EzUC2JAZUzltjzXFex9gz
	 JXjkRTTbrM49iCnT7psYgjmt+lTr6nSc0s8lV45vPKLWV+VVbdGCi6yQh1g1OKdHqu
	 JLV5vXXqUDuEjQpUASxRCcK6yRgyqZPaDtzTdAORLdUbkzPTTmXbu0JthoZcCvlcXE
	 WUZD7vztZvkDDcpY13wqB4lm1K1Uf+eIKkwZEcwdAEz6jvbArL9yPdN+aEunnzbu0M
	 5CQZzez8K4tRZHjSjt75Q2bu4IwRPStMhp6t/Y3idVuxk8xa7cbX5bdGOLDreHbpyx
	 XpV/ieZmqntcA==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetCA-00000006Mln-1uv2;
	Sat, 19 Dec 2026 07:05:50 -0500
Message-ID: <20261219120550.281161738@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:32 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 stable@vger.kernel.org
Subject: [for-next][PATCH 08/16] tracing: Roll back soft-mode refs on register failure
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

In __ftrace_event_enable_disable(), when enabling an event in soft mode
(soft_disable == 1), file->sm_ref is incremented,
trace_buffered_event_enable() is called, and
EVENT_FILE_FL_SOFT_DISABLED_BIT is set before calling
call->class->reg(call, TRACE_REG_REGISTER, file). If reg() fails, none of
these soft-mode updates are rolled back.

Leaking trace_buffered_event_ref permanently pins the per-CPU temporary
event pages, and leaking file->sm_ref allows a subsequent soft-mode enable
on the same file to bypass TRACE_REG_REGISTER via the refcount fast path
(sm_ref > 1). Moreover, if the event is later enabled and the trace
instance is removed, event_trace_del_tracer() sees a stale sm_ref > 0,
skips TRACE_REG_UNREGISTER, and frees trace_event_file while it is still
linked to the event, causing a use-after-free.

Deferring trace_buffered_event_enable() until after call->class->reg()
succeeds also avoids per-CPU page allocation and IPI/RCU teardown under
event_mutex on failure; trace_event_buffer_lock_reserve() safely falls
back to __trace_buffer_lock_reserve() when trace_buffered_event is NULL.

Reproducer (using trace-events-sample module to fail register_fprobe()):

  cd /sys/kernel/tracing
  modprobe trace-events-sample
  echo 'f:fprobes/testfp sample_timer_cb' >> dynamic_events
  rmmod trace-events-sample
  mkdir instances/B
  echo 'traceon' > instances/B/events/fprobes/testfp/trigger
  cat instances/B/events/fprobes/testfp/enable
  modprobe trace-events-sample
  echo 1 > instances/B/events/fprobes/testfp/enable
  rmdir instances/B
  sleep 2
  echo > dynamic_events

Before:
  1) After the failed trigger write (-ENOENT),
     `cat instances/B/events/fprobes/testfp/enable` prints:
       0*
  2) `rmdir instances/B` skips TRACE_REG_UNREGISTER due to stale
     sm_ref == 1 and frees trace_event_file while it is still linked to
     testfp, causing a use-after-free when sample_timer_cb fires and
     leaving `echo > dynamic_events` failing with -EBUSY.

Expected:
  1) After the failed trigger write (-ENOENT),
     `cat instances/B/events/fprobes/testfp/enable` prints:
       0
  2) `rmdir instances/B` cleanly unregisters testfp before freeing
     trace_event_file, and `echo > dynamic_events` succeeds with no
     warnings or use-after-free.

Defer trace_buffered_event_enable() until after registration succeeds,
and clear EVENT_FILE_FL_SOFT_DISABLED_BIT and decrement file->sm_ref on
registration failure.

Cc: stable@vger.kernel.org
Fixes: 1cf4c0732db3 ("tracing: Modify soft-mode only if there's no other referrer")
Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Link: https://patch.msgid.link/20261217011654.75655-4-mhiramat@kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 7703fd1a203a..1018ed8f83ee 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -884,12 +884,8 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 		 */
 		if (!soft_disable)
 			clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
-		else {
-			if (atomic_inc_return(&file->sm_ref) > 1)
-				break;
-			/* Enable use of trace_buffered_event */
-			trace_buffered_event_enable();
-		}
+		else if (atomic_inc_return(&file->sm_ref) > 1)
+			break;
 
 		if (!(file->flags & EVENT_FILE_FL_ENABLED)) {
 			bool cmd = false, tgid = false;
@@ -922,6 +918,11 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 						  &file->flags);
 					tracing_stop_tgid_record();
 				}
+				if (soft_disable) {
+					clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+						  &file->flags);
+					atomic_dec(&file->sm_ref);
+				}
 				pr_info("event trace: Could not enable event "
 					"%s\n", trace_event_name(call));
 				break;
@@ -931,6 +932,9 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 			/* WAS_ENABLED gets set but never cleared. */
 			set_bit(EVENT_FILE_FL_WAS_ENABLED_BIT, &file->flags);
 		}
+		if (soft_disable)
+			/* Enable use of trace_buffered_event */
+			trace_buffered_event_enable();
 		break;
 	}
 
-- 
2.53.0
