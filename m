Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335844;
	b=x6fyfGiWTlFh5Zk3lpldtMCQyR56LsXUYQqHGnWfrsZHQiAj9HJrD4Mj++HYqrMSDb2U
	 lVcJvEsC7Hy0EY2sTwu4I7P/FWSIdQaM+LkM1h+xCE60afewriLffdKfBmXKBefh2pcvf
	 GSkmfIa5Sm3MzQQi/NT+Bm+ArW309veBHWdwshZIwNHUUIsAULeO0v7YA/whZB6uCNVFd
	 0Knay/qzviKQx9kXb49cTAK4bekmcu+txZ32yZRcyhwcRRyD2sLpq+eSqoJNj8Fqoku75
	 tXhOXbV9vPvS9ZiRyWeS5CSyOj3tRPLhtBeDoS/c30KZonu/cejcUNavmMQ0IiFrOvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VMZKtAOzb3ZSCUX5smrScP/kVkK+UYRNd8qvFoYbXdA=;
	b=oVWh7yc9oZHP6lmTqG1mhJ4CmbW8S9srLMB+EHvIMe4w9OuywDaZGumFROkv/2hmE1aN
	 430cmTA2kbCCFLjLUAYgob5+4zNcPREnwpciRVMG8WZu/b76Ie+SFGy4rJOx7+YXLVu15
	 KpI1cdxzHbM0GvBgcwIF+HG7fs1JQLPV/ks/Hlt52Rm2yH0qgxoKCE9JGNRV4b8OqXw11
	 9xIPDqew3FUw7EH095R4HCK3J1JMK1cY3SWH0VzHUVo6WZ5R0E0+anEEN1O4FYgSjHLON
	 Bj56R9E4Bc/PnlCD4Qb2mSF76XLpfmzbp7gYhzf3iWGT9VN/NueMwKx4uvUwWi/AB4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YPiYUP/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4AE606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 22:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPiYUP/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 918071F000C2;
	Thu,  3 Dec 2026 22:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335843;
	bh=VMZKtAOzb3ZSCUX5smrScP/kVkK+UYRNd8qvFoYbXdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YPiYUP/Y/Fjm4FhGBpq92ihz1WvdXAfdF7hAnlSQ5DBFVsAWWzsPDBUWqSME+EFww
	 L6+GP9O+oQtxB2KM3RDgSVMndMFno7e0SLnUD9xPUCYcPX5QnpbA5waU6LMrIeh3aY
	 aqf67RLSddnjJTTqfj4qYzDUM3vjPRa9gp9KVY06XxSvpAENtIhwq5QvDZnycUabeT
	 +fs0CsiduCzdcRAM2L4MNLy3CBlV2O7XYh0rLnGmGkBGaq43v1ZLwYOkAqEDaqlWJp
	 0iNk4taFO5FofZVJcoWqWYue2aeD5fxyFljSrEQn3aKb0NAkrlv6Y1jTUTCNf+SYQ+
	 0HbTv+cKw2CmQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] fgraph: Allocate shadow stacks inline with GFP_NOWAIT
Date: Thu,  3 Dec 2026 17:10:41 -0500
Message-ID: <20261203221001.791316-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120219-varsity-dispense-b420@gregkh>
References: <2026120219-varsity-dispense-b420@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Vineet Gupta <vineet.gupta@linux.dev>

[ Upstream commit 700e5c063fd765fd09c1007ec8a927bddd82798b ]

When ftrace graphing is turned on, all tasks in the system missing
return stack page are assigned one. This is done in a simplistic
multi-sweep loop of FTRACE_RETSTACK_ALLOC_SIZE (currently 32) tasks
at a time as follows:

   start_graph_tracing()
	do {
		alloc_retstack_tasklist
	} while (-EAGAIN);

   alloc_retstack_tasklist()
	alloc x32           # GFP_KERNEL, may sleep
	rcu_read_lock()     # preempt off
		for_each_process_thread    walk N_total, no cond_resched
                     t->ret_stack = new_page
	rcu_read_unlock()   # preempt enable but no explicit yield

Each successive iteration of loop invokes for_each_process_thread()
which doesn't support cursor based resume and always restarts from the
init_task. Thus each successive loop needs to skip the tasks assigned
ret_stack in prior sweeps and thus take longer and longer to find the
candidate 32 tasks. And while the loop end calls rcu unlock,
and re-enables preemption briefly, there is no explicit yield.

The total number of iterations turn out to be

	N_total * N_null / (2 * FTRACE_RETSTACK_ALLOC_SIZE)

where N_total is the number of threads on the system and N_null the number
of those whose ret_stack is still NULL. After boot with no fgraph user that
is every thread.

This is not a tracing-only path. Since commit 4346ba160409 ("fprobe:
Rewrite fprobe on function-graph tracer") fprobe is built on fgraph,
so an ordinary kprobe_multi BPF attach that flips ftrace_graph_active
from 0 to 1 pays the whole cost inside one bpf() syscall. Commit
2c67dc457bc6 ("tracing: fprobe: optimization for entry only case")
narrows that to return and session probes but does not remove it.

A host running hundreds of thousands of threads, with the current batch
size of 32, turns the ftrace_graph_active 0 -> 1 transition into a
multi-second, and eventually multi-minute, operation which showed up as
RCU stall and softlockup_panic on heavily loaded Meta Fleet machines
with preemption disabled.

    rcu: INFO: rcu_sched self-detected stall on CPU
    rcu: 0-....: (20718 ticks this GP) (t=21000 jiffies g=913 q=8 ncpus=8)
    CPU: 0 UID: 0 PID: 160141 Comm: bpftrace
     ___slab_alloc+0x549/0xa20
     kmem_cache_alloc_noprof+0x16c/0x340
     register_ftrace_graph+0x3d7/0x6c0
     register_fprobe_ips+0x2d5/0x310
     bpf_kprobe_multi_link_attach+0x218/0x7e0
     __sys_bpf+0x267a/0x27a0

Fix this by allocating inline with GFP_NOWAIT instead of pre-allocating
a fixed batch. GFP_NOWAIT does not sleep, so it is legal inside the RCU
read-side critical section.

A single sweep now serves every task, so the walk becomes O(N) rather
than O(N_total * N_null), and the retry loop is no longer the normal
path.

The pre-allocated array remains as the fallback when GFP_NOWAIT fails.
The runs below never needed it, so it was exercised with failslab
injection: at a 100% failure rate every task falls back and -EAGAIN
retries ~1560 times for 50000 threads, with no stall or splat.

smp_store_release() is a drop-in replacement for the smp_wmb() and
plain store it replaces.

Measured on a 60-core Sapphire Rapids machine running a PREEMPT_LAZY
kernel (CONFIG_PREEMPT_DYNAMIC=y, mode lazy), timing the write that
drives the ftrace_graph_active 0 -> 1 transition. Threads are spawned
while fgraph is inactive so every one of them has ret_stack == NULL,
and the loop was instrumented to count sweeps:

	threads   before              after
	          sweeps   time       sweeps   time
	100000     3126     15.3 s      1       0.019 s
	200000     6253     59.1 s      1       0.047 s
	400000    12503    227.8 s      1       0.092 s

The sweep count is 1 throughout. Time now scales linearly with the
thread count at roughly 230 ns per task, which is the allocation and
initialisation of one shadow stack.

Fixes: f201ae2356c7 ("tracing/function-return-tracer: store return stack into task_struct and allocate it dynamically")
Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
Tested-by: Vineet Gupta <vineet.gupta@linux.dev>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261021174406.2891598-2-vineet.gupta@linux.dev
Acked-by: Andrii Nakryiko <andrii@kernel.org>
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: Replaced upstream's kmem_cache_alloc(fgraph_stack_cachep) with kmalloc_array(), used the older ret_stack type, dropped the missing init helper, and set curr_ret_stack to -1 instead of 0. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/fgraph.c | 39 +++++++++++++++++++++++++--------------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/kernel/trace/fgraph.c b/kernel/trace/fgraph.c
index f7e0ade90500c..7fe89b7dff195 100644
--- a/kernel/trace/fgraph.c
+++ b/kernel/trace/fgraph.c
@@ -401,13 +401,16 @@ trace_func_graph_ret_t ftrace_graph_return = ftrace_stub_graph;
 trace_func_graph_ent_t ftrace_graph_entry = ftrace_graph_entry_stub;
 static trace_func_graph_ent_t __ftrace_graph_entry = ftrace_graph_entry_stub;
 
-/* Try to assign a return stack array on FTRACE_RETSTACK_ALLOC_SIZE tasks. */
+/*
+ * Loop thru all the tasks in the system and assign ret_stack.
+ * The @ret_stack_list is a small pre-allocated fallback, in case
+ * the GFP_NOWAIT allocations here fail.
+ */
 static int alloc_retstack_tasklist(struct ftrace_ret_stack **ret_stack_list)
 {
-	int i;
-	int ret = 0;
 	int start = 0, end = FTRACE_RETSTACK_ALLOC_SIZE;
 	struct task_struct *g, *t;
+	int i, ret = 0;
 
 	for (i = 0; i < FTRACE_RETSTACK_ALLOC_SIZE; i++) {
 		ret_stack_list[i] =
@@ -424,19 +427,27 @@ static int alloc_retstack_tasklist(struct ftrace_ret_stack **ret_stack_list)
 
 	rcu_read_lock();
 	for_each_process_thread(g, t) {
-		if (start == end) {
-			ret = -EAGAIN;
-			goto unlock;
+		struct ftrace_ret_stack *rs;
+
+		if (t->ret_stack)
+			continue;
+
+		rs = kmalloc_array(FTRACE_RETFUNC_DEPTH,
+				   sizeof(struct ftrace_ret_stack),
+				   GFP_NOWAIT);
+		if (!rs) {
+			if (start == end) {
+				ret = -EAGAIN;
+				goto unlock;
+			}
+			rs = ret_stack_list[start++];
 		}
 
-		if (t->ret_stack == NULL) {
-			atomic_set(&t->trace_overrun, 0);
-			t->curr_ret_stack = -1;
-			t->curr_ret_depth = -1;
-			/* Make sure the tasks see the -1 first: */
-			smp_wmb();
-			t->ret_stack = ret_stack_list[start++];
-		}
+		atomic_set(&t->trace_overrun, 0);
+		t->curr_ret_stack = -1;
+		t->curr_ret_depth = -1;
+		/* Make sure the tasks see the -1 first: */
+		smp_store_release(&t->ret_stack, rs);
 	}
 
 unlock:
-- 
2.53.0

