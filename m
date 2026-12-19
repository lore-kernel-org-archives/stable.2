Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681951;
	b=IXzPfKQsXLYfuiZa04RHQC+CV34A3wcuBnqhZualpvoiNIrYtSeneXOYyf7rpV45834J
	 VST4xBYUkjAvlLHVZKWSbloAkqERFxyaTsTi75B2DNIkFYZnRE+usjdcsNXvra86DFHL7
	 DDQcZPsO0QInI8igxmhoQb4aCUgmLpuqzeNPSuXMn5Q3/mtXJwbuvJ695V3Ng+jC50VTI
	 USeaq3IuHuRnKq0Q/iDHqZTavaaJoq/lpfqMluHsV4dOZl4TQj0HuhYwCK2NuU/GHR7AG
	 4SHml9HFTFJXZXWWfvQk+uWNFYD7cERCah07KfaOIKIg19Y6JQ1rHpcSUQOsABj1sAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681951;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=GElmRKEmDjgL0+cNe18OU5Uxi0ZCQBUNBXrQZLO02Fs=;
	b=Kt2XPRdsEZBGNKD1+7CGFF08DHPmLHRGOf3MYnS7mBfgH2c1N/dkH1gakohvDrmuVsE5
	 1kLrfhfiJ5um+744Cx7NmzAJsh57bGnY1ztEC1Y4zXSdkkjU67fA55rsaiU5W3WTO0SiE
	 OX57rOtEXVuHFnXXnzP97L2qTJputZNWkjlZn5rTgfhb3Jt3dPR8J8n15TssM9t3ZmOl/
	 pGTZ9oRusA+/WiZ88sSs7RsWhfAFdmhPHLiyQEVLXNjQGFJZIxSsv1odsI/3jHxjS3wku
	 S7EVrw7jKIBT93sj7ffFJcUjLz7bq8gCsJOvVSi7ZoyNyYHc3hwQAMrB3683sVjWllA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFS9zE3D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4040E60A262B;
	Sat, 19 Dec 2026 12:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFS9zE3D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC6C31F000D9;
	Sat, 19 Dec 2026 12:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681951;
	bh=GElmRKEmDjgL0+cNe18OU5Uxi0ZCQBUNBXrQZLO02Fs=;
	h=Date:From:To:Cc:Subject:References;
	b=EFS9zE3D2PSpfQ8Bk7xr5cnV1Nf5BkP5od502z7Fp2B7tJ3DkMgQz2Z6udx6G7Got
	 t5uAFLvRMnu+KKbrrdnP4/FBPU0350TnK3EDA46JjIjszLgpIxWsg5uKCLPAHUTm19
	 1H7FBDgcWA/kPalRgjOfNcFmsutdO9dqVGtdPDdfuN5+VG/irxuykIC9L4Z6wvgdnn
	 G5tNXcpg9aQCodCK9/X57gxouliQUwfDQNRTc6tGkiQLlMj6BC/rsBxNvIU1/PlQ3p
	 amAX+OidYWEjS7BdIyFGUjw8XiM+lr51omU7TTg7Xo+ZsX92goyKx1d/fEUuTEC5Pi
	 0dgyHWYUzwYRQ==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetCA-00000006MlE-15ky;
	Sat, 19 Dec 2026 07:05:50 -0500
Message-ID: <20261219120550.064792423@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:31 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 stable@vger.kernel.org
Subject: [for-next][PATCH 07/16] tracing: Publish trace_buffered_event with release barrier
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

trace_buffered_event_enable() allocates a per-CPU page without __GFP_ZERO,
zeroes only the ring_buffer_event header with memset(), and assigns the
pointer to per_cpu(trace_buffered_event, cpu) without a release barrier.
This leaves stale data in the rest of the page, while remote CPUs running
already-enabled events (for example when adding a filter or entering soft
mode) read trace_buffered_event with a plain per-CPU load and immediately
dereference event->type_len in trace_event_setup() -> rb_event_data().

Even when the page is zeroed with __GFP_ZERO, on weakly-ordered
architectures such as arm64 a remote CPU can observe the newly published
pointer before the page zeroing is visible, reading stale event->type_len
bits that can trigger WARN_ON_ONCE, corrupt the event header, or invoke
skip_time_extend() and write past the buffer near max_len. This ordering
guarantee is also required before deferring trace_buffered_event_enable()
until after event registration succeeds.

Allocate the per-CPU page with __GFP_ZERO (dropping memset()), publish
per_cpu(trace_buffered_event, cpu) with smp_store_release(), clear it with
WRITE_ONCE() before freeing in trace_buffered_event_disable(), and pair
with READ_ONCE(*raw_cpu_ptr(&trace_buffered_event)) in
trace_event_buffer_lock_reserve() (preemption is already disabled there,
and the comparison-only commit, discard, and timestamp paths do not
dereference the pointer).

Cc: stable@vger.kernel.org
Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Link: https://patch.msgid.link/20261217011654.75655-3-mhiramat@kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 181b565786a9..72038dbb3255 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1794,7 +1794,7 @@ void trace_buffered_event_enable(void)
 
 	for_each_tracing_cpu(cpu) {
 		page = alloc_pages_node(cpu_to_node(cpu),
-					GFP_KERNEL | __GFP_NORETRY, 0);
+					GFP_KERNEL | __GFP_NORETRY | __GFP_ZERO, 0);
 		/* This is just an optimization and can handle failures */
 		if (!page) {
 			pr_err("Failed to allocate event buffer\n");
@@ -1802,9 +1802,12 @@ void trace_buffered_event_enable(void)
 		}
 
 		event = page_address(page);
-		memset(event, 0, sizeof(*event));
 
-		per_cpu(trace_buffered_event, cpu) = event;
+		/*
+		 * Order page zeroing before publishing the buffer pointer
+		 * to remote CPUs.
+		 */
+		smp_store_release(&per_cpu(trace_buffered_event, cpu), event);
 
 		scoped_guard(preempt) {
 			if (cpu == smp_processor_id() &&
@@ -1853,8 +1856,10 @@ void trace_buffered_event_disable(void)
 	synchronize_rcu();
 
 	for_each_tracing_cpu(cpu) {
-		free_page((unsigned long)per_cpu(trace_buffered_event, cpu));
-		per_cpu(trace_buffered_event, cpu) = NULL;
+		struct ring_buffer_event *event = per_cpu(trace_buffered_event, cpu);
+
+		WRITE_ONCE(per_cpu(trace_buffered_event, cpu), NULL);
+		free_page((unsigned long)event);
 	}
 
 	/*
@@ -1905,7 +1910,8 @@ trace_event_buffer_lock_reserve(struct trace_buffer **current_rb,
 		 * is still quicker than no copy on match, but having
 		 * to discard out of the ring buffer on a failed match.
 		 */
-		if ((entry = __this_cpu_read(trace_buffered_event))) {
+		entry = READ_ONCE(*raw_cpu_ptr(&trace_buffered_event));
+		if (entry) {
 			int max_len = PAGE_SIZE - struct_size(entry, array, 1);
 
 			val = this_cpu_inc_return(trace_buffered_event_cnt);
-- 
2.53.0
