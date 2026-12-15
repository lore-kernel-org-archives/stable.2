Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340355;
	b=nUvchiNkNzFsMVjgvpjn4rPQ/949E21FprqkQzdeiIUhnopFC8jXgCa8cinN/S7P4/D/
	 2uMksIYVtqzJ/jOZtSqnbrXQ5fZtfB3PjNR1WyBAFHFBlOrPCambo7/cUTL06Y2HFnEGn
	 /8fmq633+nLhHDHAI22ZK0LnWo1sTuSh+yeTt7BKTzuqUVSJm3zkMiT+sqYEOCYwSOack
	 /V5NU/zxQHCPuZTXgkwNgnnHUO8nBhnXYbMIMI/Y5KVmcY7e6TH8MgWacGDVMCUWVSnlC
	 TL7UbqMD1x8qzy1s2IgBGi7V4oI8RM+31sxgW8PU0NI4Sk9AolAPM2aVJLoxMyPAafg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340355;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g9ELePCz4A9EW8E9j5Rjdoi5d7jZ6duUTvSqji52z6k=;
	b=tGMYABT6gwnwVIq1Duxj+sBZ8i7nXl2tXcIUaHC6jcAVLb7GpvMs/+ETgB9TqXsWwLG4
	 s5n/BofAk1xx1dKBGMYjkzQAcAQuQ51p8vpC06vIm4eH3/A735K/rWRTzFpFDbQEzX7uj
	 0RujjRg4DsLc4X628oiTMA+BxraK7Uy9E/3yFtnRDpnQ7cn9GuE5FnvHc25aBh6Hoa0VS
	 ZmnC6ZsdgW2n5eWMUxWB4KFVTsCQgoXyvydxlXyBQcO5gDJPHtNYqQbLAxHrirSEWYj+l
	 T3uupuiUyeJc/roTkx/6OPq2V9SF9OkCRJNedLXz9U7g7fF/F5cmORuRD1GQrLXk+nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VWYwF4fG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E125F606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VWYwF4fG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9BEA1F0156E;
	Tue, 15 Dec 2026 13:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340354;
	bh=g9ELePCz4A9EW8E9j5Rjdoi5d7jZ6duUTvSqji52z6k=;
	h=Subject:To:Cc:From:Date;
	b=VWYwF4fGveyBfmQXaE2eWb1D0smiqydetgi3Dpd4r3rEWZ9QUeMjriDZMyciMA7yT
	 L0fmdClnthpJhMdkKA1p7JAu0wVTXg1SQbz2KMMnUN9pIMuSWjAiIOv5BQslukkSVv
	 //N5ipS+FAH61oEL2CDHjNFtk9FhI4EksPcUT8Zo=
Subject: FAILED: patch "[PATCH] sched/deadline: Clear stale rq->dl_server when core-sched" failed to apply to 6.18-stable tree
To: sieberf@amazon.com,mingo@kernel.org,peterz@infradead.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:03:15 +0100
Message-ID: <2026121515-supreme-said-3464@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x d2583cb031135d3e2f6eeec9049fc2066fd3655c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121515-supreme-said-3464@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d2583cb031135d3e2f6eeec9049fc2066fd3655c Mon Sep 17 00:00:00 2001
From: Fernand Sieber <sieberf@amazon.com>
Date: Thu, 12 Nov 2026 18:15:44 +0200
Subject: [PATCH] sched/deadline: Clear stale rq->dl_server when core-sched
 replaces a pick

With core scheduling and the fair server, the forced-idle accounting
warns from an idle core:

  WARNING: kernel/sched/core_sched.c:263 at __sched_core_account_forceidle+0x1d6/0x1f0, CPU#0: swapper/0/0

The core is in forced idle with no sibling running a task. The reason
is a stale rq->dl_server causing the idle task to incorrectly be
considered as carried by the deadline server. The idle task then wins
over a runnable sibling task and the whole core is idle despite having
runnable tasks.

The timeline below describes the issue:

  Setup. CPU0 and CPU1 are SMT siblings.
  - CPU1 runs R, a SCHED_FIFO task with cookie X.
  - CPU0 has C, a CFS task with no cookie, which has been starved.
    So CPU0's fair server is due to step in.

  t0, CPU0 picks for the core.
  - pick_task(rq0) goes through the deadline class, which picks the
    fair server, which picks C. As a side effect it sets
    rq0->dl_server = &rq0->fair_server.
  - pick_task(rq1) picks R.

  t1, ranking. C->dl_server is only set once C is switched in, so C
  ranks as CFS. R (RT) beats C (CFS), so the core cookie becomes X.

  t2, matching. CPU0's pick C has cookie 0, not X, so it is replaced.
  There is no cookie-X task on CPU0, so the replacement is idle, and
  CPU0 is forced idle.
  - The code sets rq0->core_pick = idle and rq0->core_dl_server = NULL.
  - The bug: it leaves rq0->dl_server pointing at CPU0's fair server,
    even though idle didn't come through any server.

  t3, CPU0 switches. CPU0 is the selecting CPU, so next = idle, and
  put_prev_set_next_task() hands the stale rq0->dl_server to it. Now
  idle->dl_server is CPU0's fair server.

  t4, C leaves. Load balancing moves C to another core, so CPU0 has
  nothing runnable. The stale link stays on idle.

  t5, the next core-wide selection (when CPU1 reschedules, say on a
  wakeup).
  - CPU0's pick is idle, and the ranking sees idle->dl_server set, so
    it ranks idle as a deadline task.
  - idle now beats R, and the core cookie becomes idle's cookie, 0.
  - CPU1's R has cookie X, not 0, so CPU1 is forced idle.

  t6, result. The whole core is idle. R is runnable but can't run, and
  nothing runs on either CPU. That's the WARN in
  __sched_core_account_forceidle(): forced idle with no sibling running
  a task. It lasts until CPU0 goes through a full schedule that resets
  its server link.

With this patch, step t2 also does rq0->dl_server = NULL. At t3 idle
gets no server, and at t5 it ranks as plain idle, so R wins and keeps
running on CPU1.

Fixes: bd9bbc96e835 ("sched: Rework dl_server")
Signed-off-by: Fernand Sieber <sieberf@amazon.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261112161548.78189-2-sieberf@amazon.com

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 515b9d0353ce..42b99be94870 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6453,10 +6453,15 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 				p = sched_core_find(rq_i, cookie);
 			if (!p)
 				p = idle_sched_class.pick_task(rq_i, rf);
+
+			/*
+			 * Neither a core tree pick nor idle comes through a
+			 * DL server; drop the one the replaced pick left.
+			 */
+			rq_i->core_dl_server = rq_i->dl_server = NULL;
 		}
 
 		rq_i->core_pick = p;
-		rq_i->core_dl_server = NULL;
 
 		if (p == rq_i->idle) {
 			if (rq_i->nr_running) {

