Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423124;
	b=mWJmPTk1q7G/nvksIzkgSkR4MHhw6yTiLgmZQEPzHK+5BqnmQaqxU3+NbJt8Yd14we23
	 t48iFFvnZ6OtPDSiLZiWuPqo/oDxQBVMFoBYvtPPRnGqplVgZcgPQXJZX5qn3ERUIizLU
	 HKJ1ywuIXjmj8gAh0HuKn4uOB1X2QcuGYZV43Rt6enBe+ixXM1ZDQNz1H4hsguO4oES5K
	 hAb9ygYdij7SsGqWmU/7G5R7CY549Wd51tK1HHq0lUd5SR7B6IglFJaX5H45iXRAZS+8/
	 Q/CQH4J5jCLt7mKBNJdlL3UDQTQyYpRr4rdJiVcEqA4nAN+hCTfpH/4tOwRQB/st45Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423124;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JsEELVGRpfpFPT9K+cNjQUQ18pG0zTywje3bc3So6Z8=;
	b=INcnQTt/9VmRs6LlAs1+WQ1hmlyoCBkxm/cZRa4mNDojkbmQoa1GJAHZFBGzI1Rqzvug
	 +/nrRrNt6UgGK01KM5YdTw2K6PJkpMY+BUQG5gUgKUUO9+1LjOuYo19SJjEtQlgVHUOkE
	 wP8FaRZsR0JmrnPcvf0MQqR6sNfXN0fV6IRVWrUkKgjMJynNfy/ZMp5y3Th3J41yiijyQ
	 S1ZYXvi13iYWkP5IQ/m3juR1vOJ3o0DXwLdbDecrnfRor+QTVPVd7tTKjXl7ZlfKRWdfH
	 47vxAMeKvSL4URdbWj0TPdRaasHjnVSzJKNrB25UUwBGHhncnmkretUxjzaPMb6oETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hg/w1xVW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E419606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hg/w1xVW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82851F01565;
	Wed, 16 Dec 2026 12:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423124;
	bh=JsEELVGRpfpFPT9K+cNjQUQ18pG0zTywje3bc3So6Z8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hg/w1xVWuNovzQ0WHhOrPIx9c+VLZgonIRTJMvJdxICdDJ8DK2A+q+rro+aYqEDLS
	 3Ug2/OxOJFtxitf0h7E1GmJKoJq6ppPHU4Zp2eh0mannluUp8TDJOJdegT0ut+pP+L
	 YDiRdOb5/NFzz3le2u+uBHgDXZujw9byqcIRGW457D7U+XpbiVirgyaA+g1/6/L8pH
	 FZKlQnAliYhtu0w7bLNy6pqY4ZCwRqBE62hmzfJ+xW7OPDW626MS314ltkpgTolrHl
	 vICx7GAvgD1rZTRT7WH83SjGHzyFa+fhxZSBo39Ejka/QSea1rSlXIAP0sCBdG4KQz
	 K2RXi80sNDVAw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 8/8] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Wed, 16 Dec 2026 07:11:57 -0500
Message-ID: <20261216030904.1672893-8-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216030904.1672893-1-sashal@kernel.org>
References: <2026121509-shopper-crazed-3ea8@gregkh>
 <20261216030904.1672893-1-sashal@kernel.org>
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

[ Upstream commit 4fa83c0b9e5f92462c01baa12a382bb9da289bbd ]

When kprobes_all_disarmed is true, enable_kprobe() skips clearing
KPROBE_FLAG_DISABLED on the target probe (or its aggregator) while
returning 0. As a result, arm_all_kprobes() later skips it and leaves
the enabled kprobe permanently unarmed.

Always clear KPROBE_FLAG_DISABLED on the target probe in enable_kprobe()
and gate only arm_kprobe() on !kprobes_all_disarmed, matching
register_aggr_kprobe() and __disable_kprobe().

To ensure no callback can fire after KPROBE_FLAG_DISABLED is cleared
while kprobes_all_disarmed is true without holding kprobe_mutex across a
Tasks RCU grace period:
- Synchronously flush cur->unoptimizing_list and call synchronize_rcu()
  in disarm_all_kprobes() before wait_for_kprobe_optimizer_locked()
  asynchronously drains pending optprobe Tasks RCU grace periods.
- Wait for pending optimizer work in enable_kprobe() and
  __register_kprobe() when kprobes_all_disarmed is set, before looking
  up probes or clearing KPROBE_FLAG_DISABLED.
- Serialize arm_all_kprobes() and disarm_all_kprobes() via
  kprobes_enabled_mutex so concurrent debugfs writes cannot interleave
  while wait_for_kprobe_optimizer_locked() drops kprobe_mutex.

Link: https://lore.kernel.org/all/20261212110432.59937-4-mhiramat@kernel.org/

Fixes: afd66255b9a4 ("kprobes: Introduce kprobes jump optimization")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 66 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 60 insertions(+), 6 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index e75c5578db6a0..0bdd352e4ac23 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -852,6 +852,24 @@ static void kick_kprobe_optimizer(void)
 		wake_up(&kprobe_optimizer_wait);
 }
 
+static inline void flush_unoptimizing_kprobes(void)
+{
+	struct optprobe_generation *cur = &optprobe_gens[optprobe_cur_gen];
+
+	lockdep_assert_held(&kprobe_mutex);
+
+	if (list_empty(&cur->unoptimizing_list))
+		return;
+
+	scoped_guard(cpus_read_lock) {
+		guard(mutex)(&text_mutex);
+		do_unoptimize_kprobes(&cur->unoptimizing_list,
+				      &cur->freeing_list,
+				      &cur->cooling_list);
+	}
+	kick_kprobe_optimizer();
+}
+
 static void wait_for_kprobe_optimizer_locked(void)
 {
 	lockdep_assert_held(&kprobe_mutex);
@@ -1407,6 +1425,11 @@ static void __init init_optprobe(void)
 #define wait_for_kprobe_optimizer_locked()			\
 	lockdep_assert_held(&kprobe_mutex)
 
+static inline void flush_unoptimizing_kprobes(void)
+{
+	lockdep_assert_held(&kprobe_mutex);
+}
+
 static inline bool unoptimize_kprobe(struct kprobe *p, bool force)
 {
 	return false;
@@ -2041,6 +2064,13 @@ static int __register_kprobe(struct kprobe *p)
 
 	guard(mutex)(&kprobe_mutex);
 
+	/*
+	 * When globally disarmed, wait for pending optprobe cooling/freeing
+	 * Tasks RCU grace periods before looking up or enabling any probe.
+	 */
+	if (unlikely(kprobes_all_disarmed))
+		wait_for_kprobe_optimizer_locked();
+
 	old_p = get_kprobe(p->addr);
 	if (old_p)
 		/* Since this may unoptimize 'old_p', locking 'text_mutex'. */
@@ -2832,6 +2862,13 @@ int enable_kprobe(struct kprobe *kp)
 
 	guard(mutex)(&kprobe_mutex);
 
+	/*
+	 * When globally disarmed, wait for pending optprobe cooling/freeing
+	 * Tasks RCU grace periods before clearing KPROBE_FLAG_DISABLED.
+	 */
+	if (unlikely(kprobes_all_disarmed))
+		wait_for_kprobe_optimizer_locked();
+
 	/* Check whether specified probe is valid. */
 	p = __get_valid_kprobe(kp);
 	if (unlikely(p == NULL))
@@ -2844,13 +2881,15 @@ int enable_kprobe(struct kprobe *kp)
 	if (p != kp)
 		kp->flags &= ~KPROBE_FLAG_DISABLED;
 
-	if (!kprobes_all_disarmed && kprobe_disabled(p)) {
+	if (kprobe_disabled(p)) {
 		p->flags &= ~KPROBE_FLAG_DISABLED;
-		ret = arm_kprobe(p);
-		if (ret) {
-			p->flags |= KPROBE_FLAG_DISABLED;
-			if (p != kp)
-				kp->flags |= KPROBE_FLAG_DISABLED;
+		if (!kprobes_all_disarmed) {
+			ret = arm_kprobe(p);
+			if (ret) {
+				p->flags |= KPROBE_FLAG_DISABLED;
+				if (p != kp)
+					kp->flags |= KPROBE_FLAG_DISABLED;
+			}
 		}
 	}
 	return ret;
@@ -3373,6 +3412,17 @@ static int disarm_all_kprobes(void)
 		}
 	}
 
+	/*
+	 * Synchronously unoptimize and disarm any disabled or unused probes
+	 * still queued on unoptimizing_list, then drain in-flight non-optprobe
+	 * handlers with synchronize_rcu(). Optprobe Tasks RCU grace periods
+	 * are drained asynchronously via wait_for_kprobe_optimizer_locked()
+	 * without holding kprobe_mutex, while enable_kprobe() and
+	 * __register_kprobe() wait for it before clearing KPROBE_FLAG_DISABLED.
+	 */
+	flush_unoptimizing_kprobes();
+	synchronize_rcu();
+
 	if (errors)
 		pr_warn("Kprobes globally disabled, but failed to disable %d out of %d probes. Please check which kprobes are kept enabled via debugfs.\n",
 			errors, total);
@@ -3384,8 +3434,12 @@ static int disarm_all_kprobes(void)
 	return ret;
 }
 
+static DEFINE_MUTEX(kprobes_enabled_mutex);
+
 static int kprobes_enabled_set(void *data, u64 val)
 {
+	guard(mutex)(&kprobes_enabled_mutex);
+
 	if (val)
 		return arm_all_kprobes();
 
-- 
2.53.0

