Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423781;
	b=FjjHbZgVrIdPDItlYMcCxssPR6UQJiyY7dAzBnWqkr1XksVNhoFO0cChDzdFfCpvebW8
	 MO4p5863Jk0aSF2SLrxSslTxchpth/xfYqY/VpMNacSO1TOFtCs/+zH0wN5Ie9JIurTw+
	 ZslJEb/rsTNDlAF3tC4/kwiy/NEMnqICV085n45Uoc1Wacopog6G1exPZfx+iygvFzxgF
	 3nVSy00Hewh86WP0B0x9RFuqG+T3X//wzTR7wO2gyg4oAfOpsxW+wLHSPSThtKZwwQgGy
	 dUC7xDw1srJIPAkqpBAh/0J+wG6XH6wHvlHQylTNc0/asFiTcHLFy3XtDPjdspxKUfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yM46I2ocplg9GpZvsX7WDbCJnysSIoq2GLUuUfZT+Ac=;
	b=v4SUD3/DVvLpDzft1X9+br2IHmNqCBbEgnk9anLDiDYKqPYr+Oq/x0oIteI9YQt1FdmY
	 I1XqzGnVj6/cjfwRavGqM4Mo0Ouu0mQCy8fSo1YqIwfka+walCpSq9Rob/gb12GObhXku
	 fPA6nutau63KGYlHE5i279C3V1v47Su13yZrzOTjntFxaJ88Fae4wRKRXzNbzRdFif6K/
	 1l0xObpqgYVq2KCzgT1BfsyabRomLSmG/8+04pMU7Ue5me+BqdhQXOaHIWqqygprvzbFq
	 c4NGc+vKCJ+8G3dnRQ7GiVPdVrvZJQCd80ypTz3b9XD8yJ7xP+PtbtSWIvrGGhVOyZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPXLZv8K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACBB606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPXLZv8K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B6771F01562;
	Wed, 16 Dec 2026 12:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423781;
	bh=yM46I2ocplg9GpZvsX7WDbCJnysSIoq2GLUuUfZT+Ac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cPXLZv8KupSl1lAD78QEdZ+T5aM8+uCFmWp8WtzHLvQgfFJ9MNP61ub2Uwgx1B/rm
	 bFnoCEC8ngM5blViUn5OJbOlw74+w3GahoUul0KevcgOJCdBNUUmvFj6KDFru5F87j
	 Ij/BUkd0Y0ga32p3DXP8cf0KWqNjcAcxhPJkY7QeDQ8EnxWrML3BbgTauIWjNxund+
	 dk4deoyS8YM6ygDEXDN3TPCyjvqvnBvGQd4gDWSDze1VEdAslsk3A8Rkb5GikiSPpK
	 1BdQb+mqJ3QnXrrIXw0fr36MpjoiuJNQVE2gEggURoz+Osr6M3doEbVc+ayXzJgsHl
	 jPFziex2qZS6Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 4/5] kprobes: Fix UAF and queue cooling probes on forced unoptimization
Date: Wed, 16 Dec 2026 07:22:57 -0500
Message-ID: <20261216122135.2802764-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216122135.2802764-1-sashal@kernel.org>
References: <2026121522-defame-fancied-f824@gregkh>
 <20261216122135.2802764-1-sashal@kernel.org>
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

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

[ Upstream commit c8c1e4096830e3f2deda00661bdecfe06d113460 ]

When unoptimize_kprobe() is called with force = true on an actively
optimized probe (whose op->list is empty), force_unoptimize_kprobe()
replaces the relative jump with a breakpoint, but leaves op->list empty
without queueing op to cur->cooling_list.

Because op->list remains empty, kprobe_disarmed() returns true
prematurely as soon as the probe is disabled. When unregister_kprobes()
runs, __unregister_kprobe_top() unhashes the probe immediately, and
unregister_kprobes() frees op and the optinsn slot after synchronize_rcu()
without waiting for Tasks RCU. Any task preempted inside the optinsn slot
then encounters a use-after-free when resuming execution.

Queue forcibly unoptimized probes onto cur->cooling_list and include
gen->cooling_list in optprobe_has_queued_probes() so that the generation
is dispatched and flushed properly. In do_unoptimize_kprobes(), collect
newly unoptimized probes into a separate local list so that probes
already placed on freeing_list are not processed a second time.

Link: https://lore.kernel.org/all/179440642050.328088.13914468408589377897.stgit@devnote2/

Fixes: 06e0d3b89da1 ("kprobes: Make optprobe optimizer multi-generational and asynchronous")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 60d7b31ffca3 ("kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 50622ac002b64..cf8075e0eb00c 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -552,17 +552,13 @@ static unsigned long optimizer_passes;
 
 #define OPTIMIZE_DELAY 5
 
-/*
- * Note: gen->cooling_list is not checked here because it is strictly
- * an in-flight holding list for dispatched generations, so it is always
- * empty in optprobe_cur_gen.
- */
 static bool optprobe_has_queued_probes(void)
 {
 	struct optprobe_generation *gen = &optprobe_gens[optprobe_cur_gen];
 
 	return !list_empty(&gen->optimizing_list) ||
 	       !list_empty(&gen->unoptimizing_list) ||
+	       !list_empty(&gen->cooling_list) ||
 	       !list_empty(&gen->freeing_list);
 }
 
@@ -612,6 +608,7 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
 				  struct list_head *cooling_list)
 {
 	struct optimized_kprobe *op, *tmp;
+	LIST_HEAD(unoptimized);
 
 	lockdep_assert_held(&text_mutex);
 	/*
@@ -626,11 +623,13 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
 	 */
 	lockdep_assert_cpus_held();
 
-	if (!list_empty(unopt_list))
-		arch_unoptimize_kprobes(unopt_list, free_list);
+	if (list_empty(unopt_list))
+		return;
 
-	/* Loop on 'free_list' for disarming and removing from kprobe hash list */
-	list_for_each_entry_safe(op, tmp, free_list, list) {
+	arch_unoptimize_kprobes(unopt_list, &unoptimized);
+
+	/* Loop on newly unoptimized probes for disarming and hash list removal */
+	list_for_each_entry_safe(op, tmp, &unoptimized, list) {
 		/* Switching from detour code to origin */
 		op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
 		/*
@@ -647,6 +646,7 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
 			 * (reclaiming is done by do_free_cleaned_kprobes().)
 			 */
 			hlist_del_init_rcu(&op->kp.hlist);
+			list_move(&op->list, free_list);
 		} else {
 			/*
 			 * Keep on cooling_list until the quiescence period
@@ -1066,10 +1066,11 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 	if (force) {
 		/* Forcibly update the code: this is a special case */
 		force_unoptimize_kprobe(op);
+		list_add(&op->list, &cur->cooling_list);
 	} else {
 		list_add(&op->list, &cur->unoptimizing_list);
-		kick_kprobe_optimizer();
 	}
+	kick_kprobe_optimizer();
 }
 
 /* Cancel unoptimizing for reusing */
-- 
2.53.0

