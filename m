Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350597;
	b=dtlhFAl3/+wN//uX2Zt7SlQlgDpK5ec5+Vauds3lxpVZ6Tq4ueNBuzpKb4lxYdK57eTL
	 F2aljy3i67sqbpuxll4G9zTX6QNWqqbhuMyH/v1MiYvgtFhlj4rdoQNyRN3CPRIL6aWxz
	 MfknxDZskThnisO+P3kC2HuoLfI0ILPslECViJttPz2IgIrF9MJ6UBT/z+IkO2EY2ci1s
	 1P0zpq6I9O5M+mjoId/xOkHsF3Jan+2UleQSndVDfBangG1qxHZU4DVwRu7CgewXbPZIw
	 yl2/y4L0tD4inQ/VnGUSgc4JH0l97JCIO5NzL4t0FneHnhQDQGhtSte/Z2wT1kPQxmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350597;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DshKXEYvLbCNgJynCS8udpLuvSYDU8x0qlylQtphbWU=;
	b=h5krddpG6m74+VrpTn+rAkQyz5vpOSTXh4ryFpb0NsfncF9pRq0lynqxAwFZmLr71g/c
	 bDei/3TN8pHrMI/yP2ttLdj9TqhjVLEeBRs7C6ZI77G6gfQMZ5P+2egRXzcN37rWDw50k
	 m7SjNZGzuXUCWsgpk+ONTBF5TgMixHOZd6J9F4laiqriZ+MNVJbaTTPn+1YTss43SiUb6
	 uPsugpbkv75GYgl7dWmDU3EAg0yB8P3wbeurn5tnQ+skxFLN7EGUfxCy8+tO3mnJco+r4
	 ZMS9OTIbglSl9Sf1byoJsr7AgFi4txJhoVaYkMdHtgvrf4+jgqIgCVvWQQ5abz9Qf5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="OYJ949/f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A69606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OYJ949/f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1300B1F00936;
	Tue, 15 Dec 2026 16:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350597;
	bh=DshKXEYvLbCNgJynCS8udpLuvSYDU8x0qlylQtphbWU=;
	h=Subject:To:Cc:From:Date;
	b=OYJ949/fXn1nAQUWkjmqmIcn6QD3dyStBoUiTnDlnKiFvd8siBiF3ais3IH2BTycq
	 dObaWxOJXQcQZ/uh80ZyQR6OGaQxoH7o28s+WbXAKF/1CxF2OBRos9sEfCSrQ0u3Xn
	 AQLVg78U/5n/2RlXDSRE9UfKo2yEb+00pxTVHwUU=
Subject: FAILED: patch "[PATCH] kprobes: Cool optprobe when dequeuing from optimizing_list" failed to apply to 7.3-stable tree
To: mhiramat@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:51:14 +0100
Message-ID: <2026121514-barrack-quench-77af@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 49bb2f84fec026377a55b3df19b992082ab541a8
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121514-barrack-quench-77af@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 49bb2f84fec026377a55b3df19b992082ab541a8 Mon Sep 17 00:00:00 2001
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Date: Sun, 13 Dec 2026 19:59:44 +0900
Subject: [PATCH] kprobes: Cool optprobe when dequeuing from optimizing_list

On x86, setup_detour_execution() redirects INT3 hits to op->optinsn.insn
as soon as KPROBE_FLAG_OPTIMIZED is set in optimize_kprobe(), before
arch_optimize_kprobes() patches the jump. A task can therefore be
preempted inside op->optinsn.insn while the probe is still on
optimizing_list.

However, unoptimize_kprobe() dequeues an optprobe from optimizing_list
directly with list_del_init(&op->list). If the last child kprobe is then
unregistered, kprobe_disarmed() becomes true and
__unregister_kprobe_bottom() can free op->optinsn.insn after only
synchronize_rcu(), causing a use-after-free when the preempted task
resumes.

Move the probe to cur->cooling_list instead so it waits for a Tasks RCU
grace period, and promote already-unused cooling_list entries to
freeing_list in optprobe_dispatch_generation() to reclaim them in a
single grace period.

Link: https://lore.kernel.org/all/20261212110432.59937-2-mhiramat@kernel.org/

Fixes: a30b85df7d59 ("kprobes: Use synchronize_rcu_tasks() for optprobe with CONFIG_PREEMPT=y")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index f14f7ff45961..722ea604165c 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -750,6 +750,7 @@ static void optprobe_finalize_generation(struct optprobe_generation *gen)
 static bool optprobe_dispatch_generation(void)
 {
 	struct optprobe_generation *gen;
+	struct optimized_kprobe *op, *tmp;
 
 	lockdep_assert_held(&kprobe_mutex);
 
@@ -769,6 +770,19 @@ static bool optprobe_dispatch_generation(void)
 				      &gen->cooling_list);
 	}
 
+	/*
+	 * Any probe on cooling_list that is already unused (e.g. unregistered
+	 * right after moving off optimizing_list) is already disarmed. Unhash
+	 * and move it to freeing_list now so it is reclaimed in one Tasks RCU
+	 * grace period instead of two.
+	 */
+	list_for_each_entry_safe(op, tmp, &gen->cooling_list, list) {
+		if (kprobe_unused(&op->kp)) {
+			hlist_del_init_rcu(&op->kp.hlist);
+			list_move(&op->list, &gen->freeing_list);
+		}
+	}
+
 	/* Advance cur_gen to the next generation slot */
 	optprobe_cur_gen = (optprobe_cur_gen + 1) % OPTPROBE_GEN_MAX;
 
@@ -1036,10 +1050,18 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 				list_move(&op->list, &cur->freeing_list);
 				kick_kprobe_optimizer();
 			}
-		} else {
-			/* Dequeue from the optimizing queue */
-			list_del_init(&op->list);
+		} else if (!optprobe_queued_freeing(op)) {
+			/*
+			 * Dequeue from the optimizing queue. Because
+			 * KPROBE_FLAG_OPTIMIZED was already set, tasks may
+			 * have been redirected to the detour buffer via
+			 * setup_detour_execution(). Move to cooling_list so
+			 * the detour buffer is not freed before a Tasks RCU
+			 * grace period completes.
+			 */
 			op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
+			list_move(&op->list, &cur->cooling_list);
+			kick_kprobe_optimizer();
 		}
 		return;
 	}

