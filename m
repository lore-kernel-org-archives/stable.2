Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350600;
	b=pT+2RTB/yxgXhQzAUrNmWRWblqimbQF5u8rKYvCqenwOrI1A+DyzrtccuioHNxjOw2BT
	 Ve7nBHyz/3p1klNivW1CNWihGO+eV83yJU1wkFyqBNFMSfs+KLhkOFZhNec7EsPZl8ffp
	 dyk+6EFPa/kpIXPkCkAt1QGVbzLAUtlAjOqu6YSiKCwdJGFe3vf2dscL5I/bxDBjGrfT4
	 f8ojQXXp/0RYGPOqxY1GXQH5AjiT+nhfP3ziiN7a2nWoo8WPauol68Y5SFL3OSfJUKzGk
	 sVGDdIzj8cfg4o0SMHKJpfvU6WZbLGCx7SJzMF/ehTL8C5aoy2SGVS5GpnBYR2ppP3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350600;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6nSxsh5EHZPZAVbBhhG+V1n0HM7z+7EKXYJ7agPbmgs=;
	b=UnqpGUqjWH/5XD0Q5Xl6sgejYne7aGCfZXVgCPVChhaW5Qx2MiZnaUAJF4cM35iTQ2Xx
	 sVbHy/tAcH7Xl/dcCekH8A+rakMMsUY2pUifJcuPWKdQ5e3Eav/iTdD0ZRsTAcdToWD2e
	 GJ/Q9y5jAw+9RHuZ7B0lu+CIOFQFJfHkIsTFf+db79hZj+kwBCzOKMkmnulaL0B2B1top
	 BLAU+SqsX2ueFdxWaSaPILWMzqx6T2+4jvSM6/QPLAt5niJE8f/tZGS86PUCeRSBLUE12
	 fQEi+ZlUHR6uperb2cESFcdbGAkH/Z+t7QMHaF0VnTIA75PdS/FL/kxyJbK1fkng78g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujC97J5L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F466606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujC97J5L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA01B1F00936;
	Tue, 15 Dec 2026 16:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350600;
	bh=6nSxsh5EHZPZAVbBhhG+V1n0HM7z+7EKXYJ7agPbmgs=;
	h=Subject:To:Cc:From:Date;
	b=ujC97J5L/UuNtz29Dn89MoUfPeHbXb6V2CGuAkVdyTpd83Ky0xyZsoKiQt+bkTE6L
	 RqZDd65ONZmo5oPM76Mu3sCBlNUt7AOViTForG4rEkyunkTkJdYiteLWndWMnt3X3L
	 iO1NE/XGsbtVePlCjk+PZ8DvpmCtlA4a1d/oY6yw=
Subject: FAILED: patch "[PATCH] kprobes: Cool optprobe when dequeuing from optimizing_list" failed to apply to 6.12-stable tree
To: mhiramat@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:51:15 +0100
Message-ID: <2026121515-politely-harmless-434b@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 49bb2f84fec026377a55b3df19b992082ab541a8
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121515-politely-harmless-434b@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

