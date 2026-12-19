Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681951;
	b=xVZcuErfFPl7BbwCYRLfYgclyC7IykC17xRNIfeKyJLFri5R1U/aFooZRL90bqYuLW3d
	 jA/fH/jgyV3Jd5BBc7ScnzRgZBmSR/pu1yj6+1mo/RQvIoAFX0YBsAUIJUdUplDaYh6n+
	 oaUcATfG7oesTJji8eZDmrXFHlElpWt1a3SsqIKBlJHL8C3eVrJVvkYkAdFc7ctn3hFIJ
	 InfgrSn4S8N094BYnTXk0otkQXd01uZJDpdZaMVrnnM4IlYheIisOstPrMNDZ2Tv9Do69
	 0wQ/lZWlrXah5AxzrQ0parhhQQ3tQAQ+C6I8LFXzYpcOhYcqBqjLaqbEfdo2t/8H55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681951;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=3DJ66cGW5Uk1ezwXJ1Y42+VgvHCvLJJYIFC4afzdb68=;
	b=o7LrXNMWFEIZkOE6jc0gVHqKejrRrp6q5pyjTfvVMTSZUYKqDkvcQbkpLw+Ph69vIzhN
	 Y+rtUoJVwte3H+x7cw+cFhWa0cdwARMuwA4023pHIpEU+oF5e3So5Eb/PnpNFD2Ba8X4n
	 PG/Bum1xifGVn/9Qw3SsedMzmU2lm/Bg2NGAYG60jPYz3sbHj4k8ppsUsVFmRia1E0tRY
	 rLIdn0qbCRE8jmPRH2g2siBaAO7mJvKlLRPA6AEmln44d1r4s+Er40MMsLQUvfi+HJ05I
	 7dzVh1rnmsKlL89iFTRDyYlfS/ZQjXs6t5VRNVFfhVJ6Mr/aWZ8FGsjC10WNXkQVadA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QygFceTG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A9D60A2636;
	Sat, 19 Dec 2026 12:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QygFceTG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C84A1F000DC;
	Sat, 19 Dec 2026 12:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681951;
	bh=3DJ66cGW5Uk1ezwXJ1Y42+VgvHCvLJJYIFC4afzdb68=;
	h=Date:From:To:Cc:Subject:References;
	b=QygFceTG28NB2QFNnRxJTc4D3m1SjL05/ojsTWUnUOMkcig5fV8OvoYZniKG5NXQs
	 4v2ymplapFm1ldWehaJpkZvTpb/8gECgoMEWT12IMIy114sB6QmBJ/3wHIcJDsrwc/
	 wRGhEsfWp2DPyZBVqzO9r9XjrNHSXw4xIFpx8Esi61Fmy5GJLD2Ubg9M6AhW/sNXJn
	 +TdlasTDcXzqjhHDbeCbNpZCzeCkhncKSNf9bCz3RYDZHrBELesAovzQWz+sPdTvIH
	 ci9StvrI0Z7E2vPcumycwPrtn3PX4b0D4D85uI714v7uU2YceRYb7thBr9hnLxemoA
	 FdibZY21xoozA==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetCA-00000006MmN-2n6C;
	Sat, 19 Dec 2026 07:05:50 -0500
Message-ID: <20261219120550.477544967@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:33 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 stable@vger.kernel.org
Subject: [for-next][PATCH 09/16] tracing/trigger: Roll back trigger-mode refs on register failure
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

In trace_event_trigger_enable_disable(), when enabling trigger mode,
file->tm_ref is incremented and EVENT_FILE_FL_TRIGGER_MODE_BIT is set
before calling trace_event_enable_disable(file, 1, 1). If that call
fails, file->tm_ref and EVENT_FILE_FL_TRIGGER_MODE_BIT are left leaked.

This leak allows a subsequent trigger registration on the same file to
bypass trace_event_enable_disable() (and TRACE_REG_REGISTER) via the
refcount fast path (tm_ref > 1), leaving a trigger attached to an
unregistered event.

Reproducer (using trace-events-sample module to fail register_fprobe()):

  cd /sys/kernel/tracing
  modprobe trace-events-sample
  echo 'f:fprobes/testfp sample_timer_cb' >> dynamic_events
  rmmod trace-events-sample
  mkdir instances/B
  echo 'traceon' > instances/B/events/fprobes/testfp/trigger
  echo 'traceon' > instances/B/events/fprobes/testfp/trigger

Before:
  After the first failed trigger write (-ENOENT), the second
  `echo 'traceon' > .../trigger` bypasses TRACE_REG_REGISTER via
  tm_ref > 1 and erroneously succeeds (exit status 0).

Expected:
  Both `echo 'traceon' > .../trigger` writes fail with -ENOENT.

Clear EVENT_FILE_FL_TRIGGER_MODE_BIT and decrement file->tm_ref when
trace_event_enable_disable(file, 1, 1) returns an error.

Note that until the following hist and eprobe patches are applied,
event_hist_trigger_parse() (see commit 92383cef6679 ("tracing: Undo the
registration when enabling the histogram trigger fails")) calls
event_trigger_unregister() on failure and enable_eprobe() ignores
registration failure, both of which can underflow file->tm_ref and
file->sm_ref.

Cc: stable@vger.kernel.org
Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
Link: https://patch.msgid.link/20261217011654.75655-5-mhiramat@kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_trigger.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index a2487ad7fef8..af68ded77445 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -610,6 +610,10 @@ int trace_event_trigger_enable_disable(struct trace_event_file *file,
 			return ret;
 		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
 		ret = trace_event_enable_disable(file, 1, 1);
+		if (ret < 0) {
+			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
+			atomic_dec(&file->tm_ref);
+		}
 	} else {
 		if (atomic_dec_return(&file->tm_ref) > 0)
 			return ret;
-- 
2.53.0
