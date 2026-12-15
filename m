Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352469;
	b=j6tQu09CnS0Z7ySpooHyWkTeR2shrWzFdDKfdNBuJ+cE9bWt7fZBDDVU3Cv/i1k8svfg
	 061Cs6JIz1gk+oizSk5zwME7NQvYmvmG9AW9GOeJhoHMYMcBt+u0o7J99Z0rl2uwZRpcE
	 ChRrbjNm20TnpR50pXUflQb0avJWKKISMo4HPh2BRh4nypQzZXMzM5YUxZD/e1Pdno9xM
	 2BTzGjCW1SczTBqvaKwrGqLwkEn5o7GhBberi6eVh1pLrCsuHhHQIvsAWTZ6Ov28rfzqw
	 Q4rO8OmPbKUhyENP7/MUA6rigDQaeNqwdSlDcJj2puy0BjfzJ8JMQ0z+VByxbwrxoaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lUOSWT2FQdz1ZWtDqPK70ooau96fpgyi0ABfP1TPX5g=;
	b=fTxyHGvtITvmSTgynmu4n//ZrxKSCE30sr5LK5n3dvg/w97TWvkFl32P55C6h2/VMfNx
	 fP7pfcth4bdMe3OUcnzkpBCZC7zM+VmjIJgSoJ3DHxa0AzCmkEbAPgff5MaDd4nCAi8Pj
	 iU8cEQFPJTfDU8UFUZotTRSoy3Xnn+6naln1IARarZaskjovQhtdE3V2MGRI7E6ad3CBm
	 Kj2JeAl2mSEd173M0B/CilONYg/H33y6Nw5BqE7ir3ObwMMLlaJHWITExyZR4OtTqERb3
	 OYS8LY3qx+v+q2ziejOUPFKvuyeEdLBezcxiCUsUnxJrMt+kRu8Qm+OQ8HKWpGF/VSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Akw5T607;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23AE606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Akw5T607
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5BEE1F00936;
	Tue, 15 Dec 2026 16:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352469;
	bh=lUOSWT2FQdz1ZWtDqPK70ooau96fpgyi0ABfP1TPX5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Akw5T607tlpCbDdXl4r0JwyXyRcH8dIRN8esVIv0+J7R15wOpLmUZozo+si7aCoCX
	 bxrGp3CrXEX+bd1LLWiKbCbBxVq9H1ObAXqU60ZrwfZ8KbFlSR3thuzajrVDOGUdjx
	 HmtQyFbGfHMfwxLFB76j8Bb6BeYo4yu5CbUzoLsX5IUdnATjnXNRIuuCLRwfwezkDO
	 vly4Jaibo6CeYiigyfxsR7i9/1wkDxcCDiIRUmgfxmeNqbTn+oeCGkFb6x5gK2MaOE
	 gh+laBlLASsJNqUqHP5poY1W8x//6vV0tiGIxHVxoQKxI75ldu5IHoHncBYMkxJXXO
	 9eEnGjX1kq2CQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fernand Sieber <sieberf@amazon.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] sched/deadline: Clear stale rq->dl_server when core-sched replaces a pick
Date: Tue, 15 Dec 2026 11:34:27 -0500
Message-ID: <20261215163355.461794-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121516-taco-handled-57fa@gregkh>
References: <2026121516-taco-handled-57fa@gregkh>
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
[ sashal: adjusted context for idle_sched_class.pick_task() taking only rq_i instead of rq_i and rf ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index a041e50f3ce8a..acc9fb91ffe70 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6248,10 +6248,15 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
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

