Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341807;
	b=k6aiULOGOL4znsKIkgNkQjgGO7biBbUyxdaK32qrv3/0jPquqXAtvVq9fbGbwLxC7hU8
	 V38ADVhZxqnp54AZwls4sWzIMJr/f2vred14u97qEv4y0wP7ykP1BTLZyDkdLVNWEcWY7
	 hGw5aGguqjHjiQa1phllYd6voHmdq/LtPq7FFZfmva9piTtjLH7Qcz4UnVEWptE4TPUE2
	 p7PgCkLVLNexZsWOWPLc18kti5sEgSL4aTisfJ3UEGMoIto1SoEKHKEyBUu5KlmPokw35
	 vVO286m7xKmwqZ5gzMPVM+elTLFS0YGvBv7GQAcfHcwOqBOFKHwtPpjf60g5JA+03Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341807;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OcxHSI2uG/c2ZyDWAIsuXSBEPB3KgEy/ZZ/2DZiuCZU=;
	b=sh+IQ9fSpG/2lIDW1HRBlEJuTk5pUa7etBII8A6/V7x7DrcgZKqihQbnBcCrDUpG+TgL
	 7VnqtLTzF8ztKB4FUtuYhbEz5nXp22XS9VTK0z3pkGTsB15pISAOO5VHFQCqi4JLtLRUS
	 QyrFa7YKRG5c3zCCfKMLELsCsF9FcyaJi+NMIks7OPcU7mmFF58FTkJZR2qJQjUovOJwL
	 yrd08PjoIYMCE/7ORvGjgfVZ9Mpuzu8xEnHG3fuFIDdOYgWPWp2enxZ5ge7DFcGExueeH
	 IAmxBFBFeV7k5uLr5leWnjU0oxd+mztre5mXF2H7Ba8VRSjULyzHjLpwAsPSJfWo1ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aKVMkrA2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3D9606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aKVMkrA2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203411F00936;
	Tue, 15 Dec 2026 13:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797341807;
	bh=OcxHSI2uG/c2ZyDWAIsuXSBEPB3KgEy/ZZ/2DZiuCZU=;
	h=Subject:To:Cc:From:Date;
	b=aKVMkrA2OF+rkSx+TJJi8ood52huxKCYL2Hx1GVkNBHO7zu1gfyovrFkWNE71xirM
	 L0NIt83jlCufh9Mk5f7Sy6X6uy7x+XQVyLXeAzjt+QITcigloqxLw3DgedwzjGLmHW
	 GKhtlzSSqZTqB7LUD42t3NMk8FvR79u3qcI7ySxs=
Subject: FAILED: patch "[PATCH] sched/core: Clear a stale rq->core_pick after dequeue" failed to apply to 6.6-stable tree
To: lshahed@amazon.de,mingo@kernel.org,peterz@infradead.org,rkagan@amazon.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:29:10 +0100
Message-ID: <2026121510-agent-freely-24f8@gregkh>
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
git cherry-pick -x b704f052aa943903be7140fa8bd805b1de9d5afb
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121510-agent-freely-24f8@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

