Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423123;
	b=VH1rXD9Npu/nT3ByZiMTe9h8PXiUPG03e7AeAXELOe4jyzeYWda2mXJNrcDM7Ln3UekN
	 PzV4eRdoqhR8WowA87rJz2VSmueHbxKtG4Ke8yMtj/yLj608hETVVlbuUJeko6tFQrTEM
	 jsAztiUsQCpPO9il35QjHIm4uRlaq3U5oH3LXpcmx9gPAybe1Ji/keSbu/y2l7l6a9mMe
	 5wH/BWPcV1+qiSsF2Y/wnfsc+6aNEut/HCEoA0QS0Z45WNfK8C+ydLwDIVppsouGug9Mv
	 tgbzXZJKUzlt6zjlC9SYQBafs8d7IoNEsbVwEwS/6hDPyqnvMBkMqO0mSAbCxQI/dGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BJ73TvtJQ+ZxrM8PQGh+sXYnWpWCC63w8RzSrsK0srs=;
	b=uDfC1OL1V07+GQzVn3gJWm45BePup6zcRDVdxpdO5lkdm4wY2Uw8+l6aI+8TG3Gzfxuj
	 eG9uvRMRPWA7dsjeGEuNJuyaVCL0ETWgLy8FQmS/LF6uMXwBFYIKLxWkcUJuGAE3dt3Lp
	 MD1a9EI5GZ66r1e004A5PzRlyP1RbDfyrfYrAvfQV8sh0FrHAn3Xbl6ieFpp1Ho7ThJ/M
	 bYcJvyXiC7vgyTYseU4r/pQ6jmT/VypZvU7ogJSjbIHXCF1zaIvgz2tbwFBPy7J9yK8hF
	 lo5igP2JH/hqlmXSbggPy0bZwTowcTpjahHkpmu6XmOVcVYq3MIEboME5nksM6y1u2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3RqdNig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39970606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3RqdNig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630461F00936;
	Wed, 16 Dec 2026 12:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423122;
	bh=BJ73TvtJQ+ZxrM8PQGh+sXYnWpWCC63w8RzSrsK0srs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C3RqdNigHt8HX0M8omRWFd3+atHcVKKmNQ5odJJsOEG6tL31noOYa+ww0lTjRnRrd
	 BbR1nm05YQcybQ4RDyNjBSuqdqhW/Fw5el8zq0WBr4oOz2hUBKt49eciE32XWorAUy
	 KSU6GBdlAAJ1J8kj4rHUFBOYB5hHSqxVtIuQxDSxWLo8wtkjjPLTOyejMZ2ntvFpGK
	 WQRXp3mmqYncpVMK/fdrUXcIgyekz93fyxebSrz6540PAgOflTknAqHZDi/r84UA7i
	 PVf9M59w/+Zc7qAAlvYH2taKtAj2G5zYghD/VSf6FjdKO490o8GH5X+dcmYEWesS5u
	 eJAC68WClYIUQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 6/8] kprobes: Fix UAF and queue cooling probes on forced unoptimization
Date: Wed, 16 Dec 2026 07:11:55 -0500
Message-ID: <20261216030904.1672893-6-sashal@kernel.org>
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
Stable-dep-of: 4fa83c0b9e5f ("kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index b6ff971df4511..c0637302eeaea 100644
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
@@ -1044,10 +1044,11 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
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

