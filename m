Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681950;
	b=v3Cp/mjwywdOpnSPtW3YM3ol/ihrESXC/oMlM1051pAXw0uWGUhyagZXtRtOHbnGi6gv
	 /lX6oyhO6VvJpvJ57rnQUobCM8bPdnVgkcCcgQQ0DghOJLP+tX/E9RVl3nrvwmtzbUadv
	 jVFZaJMGSi6NoBROaVgG1TTh7XCfyoOWKtBpCjkGP7qJseL52KiOAP2qCylyzjpO4OIpP
	 X2BJIrBh/70s7RDNV7jGmXOotPHt5df2aYuM/1Wmp/7thMtSp/RZpMsuqi255hNqTClGn
	 HiVWD4AebnT8e+UxIuEHyDYOPxLSlNEU5OoCK5P4UuYww8J00gAitsX0Aw5SEAu0Iow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681950;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=SypEykSA+xYoet7XchkG8fmkaQ+qBWa0xVl9LI/Ip9E=;
	b=MMRnAydfTsnv5CX8+lTJC/8tPbiUN/2G7bF5CQ6Za06ddwaJCx5urgZ7H/LYnNmsh05d
	 1kP64kZxMSoq/ht182Uhra3MmpUrNVgDQ6gHv0kwDB/LCfkKa65qF6/jiT5E+3FlH08mL
	 OvsjRNN0/zP3yjMO/ALkjGdhQB4oBdPqs/Q8aso2/+G0M2QYCQzTz2Xt0g60o56LMDeE2
	 5GDcr+9MjMu+u9ICIQLfl7es73CwyMzU0mz0ZZ9VUkDuEVj9CvDx1JNpsgwC/yzOPcUN6
	 OPPCFimoVgRW4O7ZsbiMZJis2FgXvfkcO9eVw70JaQFuoVW+vtyPRUaw9fuDlzPOsZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9UUdbtM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B90606A680;
	Sat, 19 Dec 2026 12:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9UUdbtM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44E481F000D9;
	Sat, 19 Dec 2026 12:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681950;
	bh=SypEykSA+xYoet7XchkG8fmkaQ+qBWa0xVl9LI/Ip9E=;
	h=Date:From:To:Cc:Subject:References;
	b=L9UUdbtMAxyQ63dSmc6FHD587MyY/EmJQK4x6AuEZQk8E0+aFzpg9bDN6LSjoS8N7
	 z/PrMatOQ5UFPopypHPLa4VsC3zuF8PT1zdqVFQyaGUfaHwBcLHEGCkdOlcpp2z/6j
	 4hLsSpVI0bhFl57s15c0bY3ynIhb/hSIdQyqcY195hRETy9NRf6gKhZZNm7eF+7bYK
	 sZFECGbHz5vD4cLfygrfp5ozmUFMu7M0bd7iMpbjl3w8uyVyESmDCueKx0DHNUUuCT
	 /kVA/bNNqwYAymPeQTi7H8IwLLdQ73OnAy2rZ8Qz6eWqNXKMhIsbUe1IohHzLLF1i0
	 K+sxYcjoD9FZw==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetC9-00000006MjW-2bVB;
	Sat, 19 Dec 2026 07:05:49 -0500
Message-ID: <20261219120549.432239027@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:28 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 stable@vger.kernel.org
Subject: [for-next][PATCH 04/16] tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register
 failure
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

In __ftrace_event_enable_disable(), when RECORD_CMD or RECORD_TGID is
enabled, tracing_start_cmdline_record() / tracing_start_tgid_record() is
called and EVENT_FILE_FL_RECORDED_CMD_BIT / EVENT_FILE_FL_RECORDED_TGID_BIT
is set before calling call->class->reg(call, TRACE_REG_REGISTER, file).
If reg() fails, tracing_stop_cmdline_record() and
tracing_stop_tgid_record() are called, but the corresponding flag bits
remain set on file->flags.

If record-cmd or record-tgid is later turned off and the event is
subsequently enabled and disabled, the stale flag bit triggers an extra
stop call and underflows the global cmdline/tgid recording refcount
(sched_cmdline_ref / sched_tgid_ref drops from 0 to -1), preventing
tracing_sched_register() from running on the next enable.

Reproducer (using trace-events-sample module to fail register_fprobe()):

  cd /sys/kernel/tracing
  echo 0 > options/record-cmd
  echo 0 > options/record-tgid
  modprobe trace-events-sample
  echo 'f:fprobes/testfp sample_timer_cb' >> dynamic_events
  rmmod trace-events-sample
  echo 1 > options/record-tgid
  echo 1 > events/fprobes/testfp/enable   # fails with -ENOENT
  echo 0 > options/record-tgid
  modprobe trace-events-sample
  echo 1 > events/fprobes/testfp/enable
  echo 0 > events/fprobes/testfp/enable   # underflows sched_tgid_ref
  echo 1 > options/record-tgid
  echo 1 > events/fprobes/testfp/enable
  sleep 1
  cat saved_tgids

Before:
  `cat saved_tgids` prints nothing (empty), because sched_tgid_ref only
  increments from -1 to 0 and tracing_sched_register() is never called.

Expected:
  `cat saved_tgids` prints recorded "<pid> <tgid>" entries (non-empty).

Clear EVENT_FILE_FL_RECORDED_CMD_BIT and EVENT_FILE_FL_RECORDED_TGID_BIT
in the registration error path alongside the stop calls.

Cc: stable@vger.kernel.org
Fixes: e870e9a1240b ("tracing: Allow to disable cmdline recording")
Fixes: d914ba37d714 ("tracing: Add support for recording tgid of tasks")
Link: https://patch.msgid.link/20261206215935.55714-2-mhiramat@kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 4722d9a8b222..7703fd1a203a 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -912,10 +912,16 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 
 			ret = call->class->reg(call, TRACE_REG_REGISTER, file);
 			if (ret) {
-				if (cmd)
+				if (cmd) {
+					clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT,
+						  &file->flags);
 					tracing_stop_cmdline_record();
-				if (tgid)
+				}
+				if (tgid) {
+					clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT,
+						  &file->flags);
 					tracing_stop_tgid_record();
+				}
 				pr_info("event trace: Could not enable event "
 					"%s\n", trace_event_name(call));
 				break;
-- 
2.53.0
