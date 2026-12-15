Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366190;
	b=2tP29g0p1zCPhjA+iN6AQ2rzDKiNXy9+82iudWQmDTjq7buJ3BisMG0H3zgFdFh1935R
	 0t1Jp5UFQRBo8ZqqYkstz4tm0AHSBPCGxqZi4TWH/SPoWK1O+C3yVea38gvDc4iAIkaZL
	 fjnKUxjheQnwcds1FWlRtMr3Q04cJfOYHRopV/FsQjIANKPmpS2Mgar3kfMYOrZW2thRw
	 t3PuEyMpKCPkKumGfv2/V6XTsUdMN/4twK8u3u4K4nZLZ9k+pPMED9XoadH7/Afs2iGcj
	 aLxkxEEQTCWvl5SCNGSY1Ko/3nUDVaztpWnafLp7rL8fYDXnaBQGEIyR4SZahWTjeNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=15tNHhi2l0fq7w5wBSy1bLToQ0nm/0AjmlmvMP7MU1k=;
	b=3wPVwHUBOWvT8a12mP2oO5wIYQw8A9HiIz8m9ah4lxQ8Sv/Q7oOWas29+vJrmGOyKxjQ
	 1ZFBigsXzqP3CzTLoULqT+K0FpWi5ZqT8Fey07rsbl93pH+WagrBJjpH1Hflsf1d8J8vj
	 IxZMSdmGos7rZoX4eHqNamAW8ey+VdIrR2MkTDKNOMj7g82qtVxJxMONmnWHsLDPgZDFJ
	 Vjcm0x+ydecOUu01OYlM48aLi3AddiX/k+lg25hUM2ESMuwzxptMnlXRxi37wc8mJT/fQ
	 PQMrR9UrOF63qkSaTougIz/QvbxdSzf2JBQpHDc191WVD+ebd4IjZaBSdlbXNIRD68w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDZ6awmM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E92F606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDZ6awmM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E877C1F00936;
	Tue, 15 Dec 2026 20:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366189;
	bh=15tNHhi2l0fq7w5wBSy1bLToQ0nm/0AjmlmvMP7MU1k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bDZ6awmMa3AGmN5VxtmEl3jUas+UInnxTalhK2MAUdvwWnH6qDEV07afsrwsUZWzD
	 8FeWK7aXP6epbKomeuciIXZurEwr3QyKXszBWYK8YFVvCguShr/uXJ06E1Dh+Pc2VD
	 NGhfwPQps/3slxQUHpY61V9M9v6rmMnnA959MUHoOWzjuGbWln1iU8GmLp+OjMLg9C
	 bbF0gAu0ZWenO8Qw8J/ulaihlNk/Kx8/Es4j6XRxFVjQk1F4OEtbGrwoMF4HBvMC+o
	 d4fZBe8Jpbk+yRY0xUHI9mgGzOEvgMqJm0KXdZA+W8U21rV5B3OrJN/C864bm6jNmD
	 k6uFrvefXVO6A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ibrahim Elshahed <lshahed@amazon.de>,
	Roman Kagan <rkagan@amazon.de>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] sched/core: Clear a stale rq->core_pick after dequeue
Date: Tue, 15 Dec 2026 15:23:07 -0500
Message-ID: <20261215202246.1891411-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121510-payer-bucktooth-13fd@gregkh>
References: <2026121510-payer-bucktooth-13fd@gregkh>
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

From: Ibrahim Elshahed <lshahed@amazon.de>

[ Upstream commit b704f052aa943903be7140fa8bd805b1de9d5afb ]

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
[ sashal: Omitted the assignment to rq->core_dl_server because struct rq lacks that field. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/core.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 6369234fd3a13..2539f2d00cc34 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -250,6 +250,13 @@ void sched_core_dequeue(struct rq *rq, struct task_struct *p, int flags)
 		RB_CLEAR_NODE(&p->core_node);
 	}
 
+	/*
+	 * @p left this rq, so it can no longer be the pick a sibling made.
+	 * This also avoids forced idle accounting charging it once it is gone.
+	 */
+	if (rq->core_pick == p)
+		rq->core_pick = NULL;
+
 	/*
 	 * Migrating the last task off the cpu, with the cpu in forced idle
 	 * state. Reschedule to create an accounting edge for forced idle,
-- 
2.53.0

