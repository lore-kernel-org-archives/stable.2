Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335495;
	b=1EEoKd9vYj6Z81O9Ntg6GO9bmMlLbpY18KvZJBttNdeTIKt6VfmnHcK75hhxwLW13cfs
	 XudkR45ttKa/Wb8plf01qf6WhXz3ogWzS3wAijKCdhpjunXItG3MOK51RaKehH1YRJ9Va
	 sFfVxvasFzF1prGtlnpUvjNUfgm7cF49cRbh04i6cMt26MfGN3BeL2DNPmiLJ3b6hgIgn
	 c4ja9WYucNtrQrMYZFa0RLy/bQ3whNgdVfty2qGZr4OCvcYR1kasc7cfEWLj4+3Rj0Ld5
	 OdeUNGREtx+0KQmm47KLNIu2CiJST3cvRNI+4L1FlqAN+yaTHqrRjlpdyjvMIQ3VFTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kKd9d+rN1vsZZaO4ProgdIDBiM6c1Uhfo4JoSxgZZO4=;
	b=sTlLM9A855bnHyRHaJ1keDRidP7v5Z2tDpr/EIDqlFdA8y8aUclHJwnkWkLkWWNY0P4J
	 e7BE5H44OokyjvXSx5O6+YTsUB087iIGiO+UhenwaMgjr6cS320AwIrctA2OzGegbyToE
	 z61xB/tDgZI3jc0z00RxTmIG7WnHV7hsVr7EcsFroKEMDOEDL3aeTPsofdr38BtZ/hUp3
	 PRXhYH6H5CdsIeYXGtTkwJkKdgg+G0/tU3Q9W6EuhQUmokV1VW0glnIaD1TjIg83wA47Y
	 k77tocKytp40MjRUqFQi2Uit5X1xIDHDrNtLQys21h2nv5wvlJUsBeAkKsRce2ruhUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIyAZmR9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9802606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 22:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIyAZmR9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFFF71F000C2;
	Thu,  3 Dec 2026 22:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335495;
	bh=kKd9d+rN1vsZZaO4ProgdIDBiM6c1Uhfo4JoSxgZZO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AIyAZmR9E4CuJRJcidV4n5Kygeypg80ujr5iTaGCUgyIn2u7+VH+JUH2q732SJnYt
	 /Gls7rIEwA8Hwxs5gUqOULkW8v5TsFdVM6Wnt/j8hOKJJjF8SNyWAH/T1nPJZbb84G
	 yDyWySf0cc9eNqDXKwGhONNNJrC6doDvKsUcdkU4ENdzcUIh/9HBAoCiRxrPU3V4+C
	 ChPXomIbNIpjQ2l3pJPd0uPqRCDHqES/p0iB0lP9Pl1cfXnHm8HL58N/lvZSsu+VVh
	 ecvDX9giz4+GQVU4jTbb0skBdxkeoQ6KNMF5Nil6lhCcQhRqBnZTwOfG8/EL2CUXEG
	 HblBqIbhxuvcQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] fgraph: Give ret_stack its own kmem cache
Date: Thu,  3 Dec 2026 17:04:52 -0500
Message-ID: <20261203220441.781798-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120252-distract-masses-25d3@gregkh>
References: <2026120252-distract-masses-25d3@gregkh>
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

From: Steven Rostedt <rostedt@goodmis.org>

[ Upstream commit 434098485bfc8f5336d5164adea0a9d102a0a09a ]

The ret_stack (shadow stack used by function graph infrastructure) is
created for every task on the system when function graph is enabled. Give
it its own kmem_cache. This will make it easier to see how much memory is
being used specifically for function graph shadow stacks.

In the future, this size may change and may not be a power of two. Having
its own cache can also keep it from fragmenting memory.

Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Link: https://lore.kernel.org/20241026063210.7d4910a7@rorschach.local.home
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt (Google) <rostedt@goodmis.org>
Stable-dep-of: 700e5c063fd7 ("fgraph: Allocate shadow stacks inline with GFP_NOWAIT")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/fgraph.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/kernel/trace/fgraph.c b/kernel/trace/fgraph.c
index c2d9937158117..2c1658d4f67ca 100644
--- a/kernel/trace/fgraph.c
+++ b/kernel/trace/fgraph.c
@@ -172,6 +172,8 @@ enum {
 DEFINE_STATIC_KEY_FALSE(kill_ftrace_graph);
 int ftrace_graph_active;
 
+static struct kmem_cache *fgraph_stack_cachep;
+
 static struct fgraph_ops *fgraph_array[FGRAPH_ARRAY_SIZE];
 static unsigned long fgraph_array_bitmask;
 
@@ -972,8 +974,11 @@ static int alloc_retstack_tasklist(unsigned long **ret_stack_list)
 	int start = 0, end = FTRACE_RETSTACK_ALLOC_SIZE;
 	struct task_struct *g, *t;
 
+	if (WARN_ON_ONCE(!fgraph_stack_cachep))
+		return -ENOMEM;
+
 	for (i = 0; i < FTRACE_RETSTACK_ALLOC_SIZE; i++) {
-		ret_stack_list[i] = kmalloc(SHADOW_STACK_SIZE, GFP_KERNEL);
+		ret_stack_list[i] = kmem_cache_alloc(fgraph_stack_cachep, GFP_KERNEL);
 		if (!ret_stack_list[i]) {
 			start = 0;
 			end = i;
@@ -1004,7 +1009,7 @@ static int alloc_retstack_tasklist(unsigned long **ret_stack_list)
 	rcu_read_unlock();
 free:
 	for (i = start; i < end; i++)
-		kfree(ret_stack_list[i]);
+		kmem_cache_free(fgraph_stack_cachep, ret_stack_list[i]);
 	return ret;
 }
 
@@ -1079,9 +1084,12 @@ void ftrace_graph_init_idle_task(struct task_struct *t, int cpu)
 	if (ftrace_graph_active) {
 		unsigned long *ret_stack;
 
+		if (WARN_ON_ONCE(!fgraph_stack_cachep))
+			return;
+
 		ret_stack = per_cpu(idle_ret_stack, cpu);
 		if (!ret_stack) {
-			ret_stack = kmalloc(SHADOW_STACK_SIZE, GFP_KERNEL);
+			ret_stack = kmem_cache_alloc(fgraph_stack_cachep, GFP_KERNEL);
 			if (!ret_stack)
 				return;
 			per_cpu(idle_ret_stack, cpu) = ret_stack;
@@ -1101,7 +1109,10 @@ void ftrace_graph_init_task(struct task_struct *t)
 	if (ftrace_graph_active) {
 		unsigned long *ret_stack;
 
-		ret_stack = kmalloc(SHADOW_STACK_SIZE, GFP_KERNEL);
+		if (WARN_ON_ONCE(!fgraph_stack_cachep))
+			return;
+
+		ret_stack = kmem_cache_alloc(fgraph_stack_cachep, GFP_KERNEL);
 		if (!ret_stack)
 			return;
 		graph_init_task(t, ret_stack);
@@ -1116,7 +1127,11 @@ void ftrace_graph_exit_task(struct task_struct *t)
 	/* NULL must become visible to IRQs before we free it: */
 	barrier();
 
-	kfree(ret_stack);
+	if (ret_stack) {
+		if (WARN_ON_ONCE(!fgraph_stack_cachep))
+			return;
+		kmem_cache_free(fgraph_stack_cachep, ret_stack);
+	}
 }
 
 #ifdef CONFIG_DYNAMIC_FTRACE
@@ -1268,6 +1283,14 @@ int register_ftrace_graph(struct fgraph_ops *gops)
 
 	guard(mutex)(&ftrace_lock);
 
+	if (!fgraph_stack_cachep) {
+		fgraph_stack_cachep = kmem_cache_create("fgraph_stack",
+							SHADOW_STACK_SIZE,
+							SHADOW_STACK_SIZE, 0, NULL);
+		if (!fgraph_stack_cachep)
+			return -ENOMEM;
+	}
+
 	if (!fgraph_initialized) {
 		ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "fgraph:online",
 					fgraph_cpu_init, NULL);
-- 
2.53.0

