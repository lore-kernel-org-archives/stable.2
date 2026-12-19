Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681951;
	b=yBKryLh5Oe93MZX70CglXRLz+4t7MNT4SZmT4qDxh2vZ0/UzDmkMZ/W338FsdwLd4iNN
	 gn6lkqJCTLHrTmZwB/vzPVeDEM12ewZevCxhMdRIxelyWFOiat1iv2Z87Up+mym2adcrg
	 tEanKaeHKbWKfuSsCpY1X/YHgdSwdI7aENt3oHp6uOpg8N93G34SBRvHdAtGk8EAm1znr
	 oPK8jNaGqQNdCAguhBCYaLTKDxjFcobsVSzYfWRb4lDGNmZ5oZE8mjZkKCm0dtGnmmCF5
	 ULKoJbj1ph7eJDohWssFI7qC/TY8s67ARUamqIBguG/oBDob6yc4sHWUkqaYTaomm5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681951;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=qH25knwlf3sbeNvUoijrY8hDO5FtD9qr/WGWmreoN6Q=;
	b=frZXhFYu3U8ZGUcGTR8PKI6tDuU52F43QPeGLIO3Tz+r1gm6xeH8z3iylmoN4pFZeKFY
	 D2HC0uWEffjWz2RGnHrmCVT5/VJEgDJAv2zd1x+3zAgq3UYF2bKUgiZgeJOXUbILE74q/
	 +q4xeum5zKnB1NzOhh1SmE34SQgKARbZQTuxzGG3L+rmVnZ0S30GkS0nn//v98AnFMyR6
	 NJrmFdduzVEtm92in89CQyeYdqOdV/Y/+kBabNI5PTgkPg90dG6kUv4lvxyh27UE0doGO
	 ZyW1pk7lRz0xGnH43E55IFQU9wSR80d1XscaHFlLPGmMeCHJ0ILyWiRytTwoTPvHupw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BryPTqUq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE2760A3808;
	Sat, 19 Dec 2026 12:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BryPTqUq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 886681F000DB;
	Sat, 19 Dec 2026 12:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681951;
	bh=qH25knwlf3sbeNvUoijrY8hDO5FtD9qr/WGWmreoN6Q=;
	h=Date:From:To:Cc:Subject:References;
	b=BryPTqUqZf9JPmUaF84TNsK0nlBhahpLaV+Q6+Z5k/hQvtX7DoCWy/GRRFVti0wVr
	 QVC+Se/vFFfHbwnRKA6qnP0kwauGVBEKce8/N9hGN2y4M6sfh0Jc62eTHHw9GnQ9vA
	 l9yGDRCI6+EdFpv/IaH/AKq1iAPWj0O8G3MwhuWhAxRs/zvZpk9J+oj7W/ENbaFynd
	 jegze9GdSMNUSqLxdC5YPvh2rmd4WKIIvJWshSdQ1C1203NioMmUymP+NL/KMnIxBy
	 VlCm2U/Ugdink1+5Ifd6GNZHqq/onkBsl04lpwTEvpZKtAx1NudS0Ox1ruURsYXZYi
	 pqx4t14W8u2cQ==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetCA-00000006Mmv-3bWF;
	Sat, 19 Dec 2026 07:05:50 -0500
Message-ID: <20261219120550.684444652@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:34 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 stable@vger.kernel.org
Subject: [for-next][PATCH 10/16] tracing/hist: Do not call event_trigger_unregister() on
 hist_trigger_enable() failure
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

Commit 92383cef6679 ("tracing: Undo the registration when enabling the
histogram trigger fails") made event_hist_trigger_parse() call
event_trigger_unregister() when hist_trigger_enable() fails, which in
turn calls trace_event_trigger_enable_disable(file, 0) to compensate for
the tm_ref and sm_ref leaks on registration failure.

Now that trace_event_trigger_enable_disable() rolls back file->tm_ref
and file->sm_ref itself on failure, calling event_trigger_unregister()
from event_hist_trigger_parse() double-decrements and underflows both
refcounts and can trigger an unmatched trace_buffered_event_disable().
In addition, hist_trigger_enable() currently masks the real registration
error with -1 (-EPERM).

Unlink the trigger and update the cond flag directly in
hist_trigger_enable() on failure, propagate the real error code, and
release filter buffering and trigger_data at out_unreg instead of calling
event_trigger_unregister().

Cc: stable@vger.kernel.org
Fixes: 92383cef6679 ("tracing: Undo the registration when enabling the histogram trigger fails")
Link: https://patch.msgid.link/20261217011654.75655-6-mhiramat@kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_hist.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index ac1467400eb9..62915f72059d 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6711,18 +6711,17 @@ static int hist_register_trigger(char *glob,
 static int hist_trigger_enable(struct event_trigger_data *data,
 			       struct trace_event_file *file)
 {
-	int ret = 0;
+	int ret;
 
 	list_add_tail_rcu(&data->list, &file->triggers);
 
 	update_cond_flag(file);
 
-	/*
-	 * On failure the caller undoes the registration, and
-	 * hist_unregister_trigger() can only find the trigger here.
-	 */
-	if (trace_event_trigger_enable_disable(file, 1) < 0)
-		ret--;
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret < 0) {
+		list_del_rcu(&data->list);
+		update_cond_flag(file);
+	}
 
 	return ret;
 }
@@ -7011,8 +7010,11 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 
 	return ret;
  out_unreg:
-	event_trigger_unregister(cmd_ops, file, glob+1, trigger_data);
-	/* The unregister frees trigger_data, skip out_free */
+	hist_data = trigger_data->private_data;
+	if (hist_data->enable_timestamps)
+		tracing_set_filter_buffering(file->tr, false);
+	if (trigger_data->cmd_ops->free)
+		trigger_data->cmd_ops->free(trigger_data);
 	goto out;
  out_free:
 	remove_hist_vars(hist_data);
-- 
2.53.0
