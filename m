Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341805;
	b=C3d30/7IE6a9sIr5GqGNuWn5BaCpJ4RwZmmC3qn5G8vXUS7BGH3vLTy/zU/HIvmGADUO
	 V8OoaIYBmNjtDfr9pFrujA47xezG/RcTHXDiRPstBZq6RmqE8hqK0WdRU6cKZSAtqe08y
	 rEWlljkqRatwyTedsq7pRvbjYMx/2owB3EtWyZMLGAWe8GmajS7R64JbbucnzWfzrdMcY
	 rBbhzU2+pfjnM6qMxa22iJYKQxajR2O8yGPLGv3m9oZZnt8PI0YrbcP0i+rD5+x1SkJDa
	 EYUnLK4h/PwIpXvFQi1eWruU1iIqQ2WtmNmAsGVudQbvyyNK/pKPF8kuwmi4z9ifmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341805;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=e6nLo0kuP4evFNb6gEwP+FXQ0e/W/7fhADJ/4uXl2Eo=;
	b=VCgb1E4cXSBKcis3kKeZQjcC8gwJDf5e/ENWgQ7QBHbBx51Zbj/g5aR6xFoTRW4TfrLP
	 fi3qph6CNE4TqjemUCbPB6Lgq9+XoUAGMU6HRPqegwwpnZhleLhvIQ41lKz489IpOdnSo
	 8TcQiBgw3ZdjiDK5wEW4PQTVq5i7ui9Og2e/JN2kl15uXqeCOFVOxNot4vS+oqGu0SRPj
	 oxXDHGPzlfZp37P79c3fUmNGOkFavRdDNrGQQ2VWuvDL19cPcvVc7CBUx9SJVzCEmhRjo
	 osR79Do61AnqE8KEUu8HiexqfIIX7OCoWe7V1kt6XBTB5GpWYbNgcN5lBeSTFIkrM4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m5iKceuK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0814D606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m5iKceuK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5876A1F00936;
	Tue, 15 Dec 2026 13:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797341804;
	bh=e6nLo0kuP4evFNb6gEwP+FXQ0e/W/7fhADJ/4uXl2Eo=;
	h=Subject:To:Cc:From:Date;
	b=m5iKceuK3Lz7GqFUHrl29ebcxJ3EPXziJvwrnRf7UhH+TE+frHY4H2+xQkt1H0MiG
	 i6C53T5OJbkA05w3wvSfMVAdT4RSG6J6irJhvkpDl4p12oWo3aUCAt+sje17cg1KD9
	 sbTX4pruJubOR3GhScxQ/P0yiASVI5QApuEwY8os=
Subject: FAILED: patch "[PATCH] sched/core: Clear a stale rq->core_pick after dequeue" failed to apply to 6.1-stable tree
To: lshahed@amazon.de,mingo@kernel.org,peterz@infradead.org,rkagan@amazon.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:29:10 +0100
Message-ID: <2026121510-payer-bucktooth-13fd@gregkh>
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
git cherry-pick -x b704f052aa943903be7140fa8bd805b1de9d5afb
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121510-payer-bucktooth-13fd@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b704f052aa943903be7140fa8bd805b1de9d5afb Mon Sep 17 00:00:00 2001
From: Ibrahim Elshahed <lshahed@amazon.de>
Date: Fri, 20 Nov 2026 10:58:20 +0000
Subject: [PATCH] sched/core: Clear a stale rq->core_pick after dequeue

A core-wide selection leaves the task chosen for each sibling in that
sibling's rq->core_pick until pick_next_task() on the sibling consumes
it. If the task is dequeued before the sibling consumes it, for example
migrated away, the pointer stays until the sibling's next
pick_next_task() overwrites it. Until then
__sched_core_account_forceidle() keeps charging forced idle time to a
task that no longer runs there and, with schedstats enabled, to its
cgroup, even after the task has exited.

Clear rq->core_pick and rq->core_dl_server in sched_core_dequeue() once
the pending pick is dequeued, and don't wait for pick_next_task() to
overwrite them.

Fixes: 4feee7d12603 ("sched/core: Forced idle accounting")
Co-developed-by: Roman Kagan <rkagan@amazon.de>
Signed-off-by: Roman Kagan <rkagan@amazon.de>
Signed-off-by: Ibrahim Elshahed <lshahed@amazon.de>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261120105822.7770-2-lshahed@amazon.de

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 42b99be94870..4b1d36c917c0 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -328,6 +328,15 @@ void sched_core_dequeue(struct rq *rq, struct task_struct *p, int flags)
 		RB_CLEAR_NODE(&p->core_node);
 	}
 
+	/*
+	 * @p left this rq, so it can no longer be the pick a sibling made.
+	 * This also avoids forced idle accounting charging it once it is gone.
+	 */
+	if (rq->core_pick == p) {
+		rq->core_pick = NULL;
+		rq->core_dl_server = NULL;
+	}
+
 	/*
 	 * Migrating the last task off the cpu, with the cpu in forced idle
 	 * state. Reschedule to create an accounting edge for forced idle,

