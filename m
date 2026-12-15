Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350595;
	b=KI8fpqun1RXIcxESZKjg98psinUgwsPKwgFtXM3xBqxTx7IMew9LOBLRXMcpZzP3fKnz
	 QMGzsI1gMbRPtMj56+gLUVCldcbVM7BKCivDgODRs01Znle1c3Laqzo0JZMxPHys0uiNl
	 +z2lbWQC3FqUhb93wmXtb+TVBnwEpjj9xwvitz9oXfTAgzgnY3NUF9RHohmEwvsX2g+Th
	 gBkWmbkAp5T1o32EMxPJOSM5pwN0wuOUcyeETQDVwKMVPWUIEcH5h661knKqgQQdwrO55
	 CpjvhNxEmzvdIJhmiKIzbkJ6zN8/f0gpmJrummTB0nJMvbV1hxBuaboABw/hrTvprcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350595;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+xc7HxxJB31YOvQi0x0ZUZGCW0mrSWPFENgKtz4qF24=;
	b=FEv843PNiMkUmIRGgOH/fLUMbrqJ8vUIGNC5JniEZvGlcy7Mf/hibmwm6F3r6QYqgOWs
	 wY+CTWXPD9DMKu9jmTovIXFNafapeqp+QTcAFKcHl4DrqcOLiDd/cuKJk7V2ODtZ+s7cL
	 ItBcAIbcnyJLQiaV7BuewEpdWc7K/I3evXETTHA3fu137oU/j1K7LG9WRcxNcb40GE5dl
	 FRuArYA+YXFuVs/wNk+GEfdH/+zpMtUA5zdBiDOcdxHZvhRk+34HDX0VU2UTySPPb0bGA
	 hpr6vuV0O0eerMdwK1VIowcuSTbIGbEd9AxkbKBg1wELuCE9iYSDp+6gAZzZpikWiQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CAdcTepV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFA5606A327
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CAdcTepV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50A611F00936;
	Tue, 15 Dec 2026 16:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350594;
	bh=+xc7HxxJB31YOvQi0x0ZUZGCW0mrSWPFENgKtz4qF24=;
	h=Subject:To:Cc:From:Date;
	b=CAdcTepVJ7E5iz7DEJrG8VUf1YT/MPZFUQAE48i2ZiIQ/OVPaPx+D52TQL8+EjlxU
	 9cjnDth2wvcayDF0SAD35DjO9Bl7XgROgI+EKNChNVT0G7up7ksZNq7l24Etejm9rC
	 xnqDzujtHoaz4Ik8pvZ1R8vPG2UeTLxWrjKeC1lk=
Subject: FAILED: patch "[PATCH] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when" failed to apply to 6.1-stable tree
To: mhiramat@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:51:11 +0100
Message-ID: <2026121511-snuff-coil-1e4f@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 4fa83c0b9e5f92462c01baa12a382bb9da289bbd
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121511-snuff-coil-1e4f@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 4fa83c0b9e5f92462c01baa12a382bb9da289bbd Mon Sep 17 00:00:00 2001
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Date: Sun, 13 Dec 2026 19:59:45 +0900
Subject: [PATCH] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when
 disarmed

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

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 6a413a8a322c..e5867faeac6f 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -873,6 +873,24 @@ static void kick_kprobe_optimizer(void)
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
@@ -1439,6 +1457,11 @@ static void __init init_optprobe(void)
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
@@ -2073,6 +2096,13 @@ static int __register_kprobe(struct kprobe *p)
 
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
@@ -2864,6 +2894,13 @@ int enable_kprobe(struct kprobe *kp)
 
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
@@ -2876,13 +2913,15 @@ int enable_kprobe(struct kprobe *kp)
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
@@ -3405,6 +3444,17 @@ static int disarm_all_kprobes(void)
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
@@ -3416,8 +3466,12 @@ static int disarm_all_kprobes(void)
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
 

