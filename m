Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365611;
	b=Ic9XQfOIQF0S6KNQTsg6Utsel5Q7SIsin5Fl8qYUKFU6eKotk32VMv9rWYFec64wJ+pF
	 qY0mF5FG2Dkd/jzn9jP0+oai792pPBo3QkcV+fjHSzotDy9f5sLvk4mESIsp9JqpFQ8QG
	 XNpOmcSRsQe2JtKuEBPSlH42H64ACGqYMnWf1hbb6X4MBwQOA/6yeXQY96NigiTbX/7Sm
	 Tl284XqU3gse3Djuxl/kNtWo0fpXZxCQ06Vo1kWLqoDBuRait1CamSP3gnx9omc0X1GpI
	 Djpk0Z1m/6eT5/GEezPnPUPLfcygsIjUsRylwdY8AO+oSOrRsCo4nTkgFDn7Pw0L7jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IHSiUPBpRsnM8VrK03JeOk4M3EFhalm8BWnZOOv7Trg=;
	b=w80LKcZJPNcJt049r109Dayrvr198wL0Qj/GNuryvTbFFVro17YAVZY0a7v9THy5JCQC
	 ztfQaKhza9qkX91J28eZ6pK3vCKFEcgp0u8XYawY/Vl8SsEnb3XHIseMxtEyWqve+4T0o
	 e2RAJbW3sw9gSBxd24f199V5sCy6pIOkOM5lt3amebSWYGFmKRFIkm+Qq74S/JJ5WAuad
	 kt8SjPg0nzq3NVKrYD2RFMuop0U8A/gI+TRi6IZKp47N4GKDz/+CU/qL5iE0zWJcWAdnL
	 zIGC6JexuKKnViFQ/DKXlEbEEGLK4p2WjqMucVc0tXl5fdIPufOXi2OlR3S8/u7jVKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZ2h6Ub8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62A8606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZ2h6Ub8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9097F1F01564;
	Tue, 15 Dec 2026 20:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365611;
	bh=IHSiUPBpRsnM8VrK03JeOk4M3EFhalm8BWnZOOv7Trg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EZ2h6Ub87VKr/bejWQBn98mbpUkkUw1j92KFxTeNwQr7+MRvsgP2SviqzexarzV04
	 ZYjiIkLm7HjRjiBH82wA2F8DQ+skpFwFTXDHbHff2WbFzl3UPlAWBcc/uiz1UAKvkq
	 fxLMdzhVqz61ko8qXYTaojqofL4g1nMlknQBDZfJkdax3RKOlVuCaABYpvAMSFv+dm
	 YXWT0hSk4boZuuB9wB96KPfVDYJo9hBpfZWbwQqM32QUe1tWol1lze4SL1qAVq0vo2
	 Mk6wFfLMJht4d9MccB5kPKpHZ2lyBT5CVxTTMh99uYAQEy3VNJw3xJlnhGn22ZxpsJ
	 2rdB3YYwXPg5w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ibrahim Elshahed <lshahed@amazon.de>,
	Roman Kagan <rkagan@amazon.de>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] sched/core: Clear a stale rq->core_pick after dequeue
Date: Tue, 15 Dec 2026 15:13:29 -0500
Message-ID: <20261215201257.1784811-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121510-agent-freely-24f8@gregkh>
References: <2026121510-agent-freely-24f8@gregkh>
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
[ sashal: omitted the core_dl_server assignment because struct rq lacks that field ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/core.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index bac0a0c819fe8..414167a5c8cf4 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -256,6 +256,13 @@ void sched_core_dequeue(struct rq *rq, struct task_struct *p, int flags)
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

