Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352167;
	b=jWN8Gz/4YTOi1U0N1PR+g5iZOXMkgbYl7Y1Uy349dyzMoVq89TaNwdIXBclTDeWlSsre
	 Ya+66nyro3MIy1yz/MWueGNMggFiTIDAorE8Gj03a03VlpuNWMFVQF3OqTaUzSppvnc+H
	 10oe8fyK9ebCyeFSUaMVvC5jd0nPFziPhaHMAt0F//jQkS4daLg+SfBoUwdpo9Segmw91
	 8/LbhEgIFyTXzZiTBzzvJp6I0jTqltMZzwLVnr8L5qQMH9Q+0/lkbOw7dwFJJbOSw1L6Y
	 +ZwJZbMfmXzmZOH0FsgRLiIe4UEHxH3/iZ8kjJ/GZQZjIaLqVl7vC0yn5cD+91ujXjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/rVR/FR7wVuve4QmojKzA+9fB7n5Buo3eQhHhS+OqvA=;
	b=yHEFKv/5eMQ4rqXtqctlQsdiP+SBH5WWdhbMxYiiMqEu4tlLUW2lTO28onOlSEdpEQsu
	 26YQilYr/tr5OeOnx4dAD6HWrt6fCFkTd74NwPz9TT5sNj99V/WqqWze981ALKGzgvgZl
	 CgaEUr13aG6ejgbAW7yA+ocdlMOcAfEqztrJQf9KLlKLJ+m5PnWTYGnYCzz7gxBzOxvIY
	 2wYWHhmUrO1jRzz5/LgIybXwD+jbc4xYCMJfl13EQuD5AWl1+rWWTzmvuIjijjdPdDAfB
	 TCPFnaOJKNbwlRZP0rbXp+8sBpqLm0RIZBg9gKE2efIKC0cUFi/0YuJ67H0AQuIywQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqeM6jqC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D3A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqeM6jqC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C5861F00936;
	Tue, 15 Dec 2026 16:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352167;
	bh=/rVR/FR7wVuve4QmojKzA+9fB7n5Buo3eQhHhS+OqvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HqeM6jqCOzQjjTRNZxenlUmFJW8R7jK/xE8/Z55U2rLl//ZSSKHnt+2D9pfmrbuYr
	 ExOAw3SFoMEpB8gJH+7KnvxAWE7NT/sUqqaX7mgdnQf0acZXPwzYN46T8J+Zb5T8kC
	 yDAkZao0hyEdaPoLBfUSnsYKiemLRX3cMKzz5MWvIiCuFRyI1LzrMim0e3s+mFlNMq
	 TQenZTm6uBDcCFuF4XRh5UI9GTxKEGr39xRh1RO7TININhyH8jvM4KfTy4fVKFjRw3
	 3aqoZi8Wuo+jJbOb1xh6lIWSyq7c2Kk1y4f6taqoLtW7+BIg8GHsc4+tSAASyCs0F2
	 y1KM1DI1fIY6g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fernand Sieber <sieberf@amazon.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] sched/deadline: Clear stale rq->dl_server when core-sched replaces a pick
Date: Tue, 15 Dec 2026 11:29:25 -0500
Message-ID: <20261215162853.270272-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121515-supreme-said-3464@gregkh>
References: <2026121515-supreme-said-3464@gregkh>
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

From: Fernand Sieber <sieberf@amazon.com>

[ Upstream commit d2583cb031135d3e2f6eeec9049fc2066fd3655c ]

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
[ sashal: Kept the single-argument idle_sched_class.pick_task() call without rf. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 53061fa6a4501..531c8a87446b4 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6222,10 +6222,15 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 				p = sched_core_find(rq_i, cookie);
 			if (!p)
 				p = idle_sched_class.pick_task(rq_i);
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
-- 
2.53.0

