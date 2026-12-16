Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391006;
	b=mWVXhUlBhxldLIeqcXo6/a2rUH9WYhgolFRQfPzzKqdc3DiWwx76Fmf4AtpCX75tyZhJ
	 qbRUFnlfxnD1KKBjLLY2QuXRxdxSCtVzkbdic40SZZFYSTGF6e8KajQkXr8c8AAR4V2rh
	 R+IOkyXyD9h0CqOa3rV3djnW3rE4gmsX1EO/dz8ya0ODqP5tp+1rky4U8PgnZLZpOArnK
	 ISIjOos9ISzcAGRdcS6vPD62w9WiC2IkD4klvp6NyzhTX2+BFC/N/mtuRZ+4tYY0d5Edl
	 K0b8jnvSPSz4ibydNwQR/6DB/6yA8pHlRAdtMaLUStoFdo3ONewJPzZHF1SaLkTiFxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8v+DI9o4a/J9zikgpIe5tl76OT5yVECTGj7Swirptok=;
	b=g6JAY7l2kCk72C95kzQG7OW3EviQcoWLeKyTlo35vFjenwI7a6nZpypnZjKmwH4JCWb6
	 SogQYKwIHErN10WhQjoyF/rO63PLi7fUTj8VbdTJYdqrX2AJ1aIQYOwnjmEeCvFMGRKgy
	 +x+XUK8vunosqoBX6tqhn6LSWXtiXEl9cu62OSniX3M8mBBh1KfL5U+8MqmCiTyfPqCy1
	 SV72+tx1pYjEY8wuJr7kAf92lYDX/wnjjlFL1OS9xZhl68CbtP19es0IGKC8k/sEYiDFy
	 K/M40iQxSSpootGqry+HeXHc/Teoq5/Ri2CAQUETu2ytRgHLl9K7Uoxjwq1+j3sW2yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrq5LQa3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33D2606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrq5LQa3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500981F01566;
	Wed, 16 Dec 2026 03:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391005;
	bh=8v+DI9o4a/J9zikgpIe5tl76OT5yVECTGj7Swirptok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yrq5LQa3LZZ1TC8b5FGxN0eaR5+UMNJjdCpWf8pyKHxO6qaDiGqkbMLe19QgAAQml
	 eKKt8k/bjsbYcU9L9EGMPNouOxToSDrX4aS0ZAe4jNBFCl/1i8YjMuBTjZHi9QxlQs
	 kzcRXyhEWO+J9vE52Wvx+kf8BbBOyL8emjXQCsYRNIjZ1lkgavFHYGO2teS3PjkstL
	 U6oiq+osz/G1MtU5r4oXOST2e49uh/pRjdXMnbiGVDawBN2lJ8fYdnoUERMComyb84
	 +AgUpbbkPyzpBCUZS+xIzr2VKoMPhd+wXdgYigcJQvtw7kTDo+ifgALjeoUahNht68
	 yurblVpSS6WSw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 5/5] kprobes: Cool optprobe when dequeuing from optimizing_list
Date: Tue, 15 Dec 2026 22:16:41 -0500
Message-ID: <20261216031402.1749891-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216031402.1749891-1-sashal@kernel.org>
References: <2026121515-passing-swimmer-7b9e@gregkh>
 <20261216031402.1749891-1-sashal@kernel.org>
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

[ Upstream commit 49bb2f84fec026377a55b3df19b992082ab541a8 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 601f4dd495509..3bb23001b729a 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -739,6 +739,7 @@ static void optprobe_finalize_generation(struct optprobe_generation *gen)
 static bool optprobe_dispatch_generation(void)
 {
 	struct optprobe_generation *gen;
+	struct optimized_kprobe *op, *tmp;
 
 	lockdep_assert_held(&kprobe_mutex);
 
@@ -758,6 +759,19 @@ static bool optprobe_dispatch_generation(void)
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
 
@@ -1024,10 +1038,18 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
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
-- 
2.53.0

