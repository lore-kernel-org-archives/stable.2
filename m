Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350609;
	b=Id/pNtUN3K2cuP5PZaJEfVpP6N2h9XhYCyLION4L8MGJRqOb6LweMKSwqycUmahnijbA
	 0zvdZyYA6BpM83GFWbur7vZ6eN+R46X5+zFpHNGEbCHpOqcgq/RuZthuDkwYolHrCUl9l
	 VAEtaF3WAufenN0MkiY73Mn+213jKrE6Er/vKZ8qrlhDjaQp4iEkdGWGEQIHlpaQbqDqW
	 phyxbb6+zZqLHhDzXowNim7mJUfvyOgAbqw4LmyqUaTKdD/H3DBIQKk9MAE4/iSKi0INR
	 SiKTH39khbSWqTwYJSoV3dV82vM68bRBh7JxZynZyJYOvi4RD5Xb8wpRmZgNX6RirMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350609;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qzEvQPQzcX3tln0E7FFAUaTIyzG6FoFTLF4W21aaS14=;
	b=eNIJbz3SMA2WZm2etLSyCz45KW/3qW5IeNX5v/lGTPa7879+lYKTjS5QJO1IgOvnKmIG
	 ESH6h3VKS5cTAG6iFKQ7PrXZHpKo7Pa1/KUXv2LgaWXJvFZ3dpSMrJ1npEBpXKdapPZkf
	 5b/C0B4DN3X8PTZEmSqlilw110qLl4gIk2ngS/K5heEH7eOYFJziHzwUlyZ8/VLuO0rdD
	 QoF7WJhNP6pV6Jt01DBwziE40QMS7IIyQmdUBl4/0+g7PNAT07jPCedgcXH0vFrEZ5Wq4
	 dMCrGR/Yi/6zIwFSuglPXtfrjFXVGTUalahHobEh6T0gu3A09ysE4hnPJeACUC/m0ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q4vGu5tM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A9F606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q4vGu5tM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FFE51F00936;
	Tue, 15 Dec 2026 16:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350608;
	bh=qzEvQPQzcX3tln0E7FFAUaTIyzG6FoFTLF4W21aaS14=;
	h=Subject:To:Cc:From:Date;
	b=q4vGu5tM4PWcAiBETFRxghtfsEepnlkqTduTNgdj8uctZgmjeYYm44NzmRIo10zaW
	 0Bdtq/k2BN8zArp2I2zNSs9o4x/c8xqCdVMkuP/kl5sHPElTUR3g0E/cMDPA5LF1pT
	 iI/yDzbdWbrZqyYe7c1M67LwqkrVDrzT2m3TSt88=
Subject: FAILED: patch "[PATCH] kprobes: Cool optprobe when dequeuing from optimizing_list" failed to apply to 6.6-stable tree
To: mhiramat@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:51:16 +0100
Message-ID: <2026121516-quality-freeload-ec14@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 49bb2f84fec026377a55b3df19b992082ab541a8
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121516-quality-freeload-ec14@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

