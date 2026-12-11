Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959981;
	b=WPO5rHaoNFxN9wtx04FeG0Ipft11jZlGd70rEzeCvIUrzZmmVw5jfYKDTWhPCd63HXlz
	 wJr2nGYXQgnAS+KRHv5UXt5Ki9PYoPWzAkpRgCl2GyPfh9MRzegiYl/MjC+vGlzuc3Pz7
	 gieyW7DVOfXBqWB22qWEsIJiJE3/r+ez9O6hDBT+JgWYl9kaI+4KvZ9K/l/Tpy3mS1yCB
	 bj/aTaad9TnHNPypUJIVVsMYTApisCewr1uQFf+uADc87382fn6B6xYQHaw5pFqXWxAKL
	 3KEpENiUlWrf4U9eeE6bqifh08d/LooYS5lrq0kAjelWNQv1EqFWeVpgDbokREl812A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959981;
	h=DMARC-Filter:DKIM-Signature:Message-Id:X-Lms-Return-Path:To:Date:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Cc:From:Subject:
	 X-Mailer:X-Original-From;
	bh=K5UNnmQXzja5HVtVUwQJdeSj/ObwUw7lF6FmjNTe+BM=;
	b=muJ59EEKuq4wrE+d44JugM8XB6etu931bvYRdkR21/MESo4jtrODDB6h8PjhtpvmTW09
	 v/5kc6gPE9O6iLplnlLvpMXjfylqBr5KlRA9Dr67NSCN4fxqfpuOTUMqwq0otaDYQ+dtR
	 4gptSs2GrG/wFWTmAZySR0LC16kLUOv9zE1aLpA03C27O1RNZw3JBJjmuDggYa1QH22GQ
	 pDeWsio6vCvtF6jxUU1DevrDYcKefrnUX8wmRPWLrNRWyT08OBbNwzmEvaOuDC6yox6/B
	 MQp+H0VZ5jbS27KW2a4t/Yw8AK12QKhwGHyL9fzQcFrNUaQgkz5GEBxifqC4oCkpA3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ldCJ1v5a;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F289606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F289606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ldCJ1v5a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796959975; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=K5UNnmQXzja5HVtVUwQJdeSj/ObwUw7lF6FmjNTe+BM=;
 b=ldCJ1v5axa/66MoJZv+CyxBZ9bun+75VcNn9O1QqD+LZz4RzbB5V9HW0wnz30SC8Tz2CXd
 +GvbtoJSPyUfJ9ChA+5UtJrgbZGNRU6UiIza/2S0/pEEARz0tsfmiZ/eoI5Fj5t3IdNsq7
 DEURO0QGYTQIhoPHZNJvpVPQ580eP9J9IpFBFUy7MNtu7Ki5S/dfnl6I+/FD4RYrcs3BX+
 yGzO9C1OFPbfYW33pNH4dQtuiksMc7JVX1tMDJ9WsKKmyDFBvUe4lfF4SzL7v0iq5pM8jk
 nSEKPaXjIeX+XjNsghpKqD0K0juMcuu8l+V2O9o+AU/0YnkBqAueLBEwO3nADQ==
Message-Id: <20261211033238.3256975-1-zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b1b6ee5+bb504d+vger.kernel.org+zhouchuyi@bytedance.com>
To: <stable@vger.kernel.org>, <vincent.guittot@linaro.org>
Date: Fri, 11 Dec 2026 11:32:38 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Cc: <peterz@infradead.org>, <mingo@redhat.com>, <dietmar.eggemann@arm.com>, 
	<linux-kernel@vger.kernel.org>, <gregkh@linuxfoundation.org>, 
	<sashal@kernel.org>, <zhangqiao22@huawei.com>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: [PATCH 6.1.y] sched/fair: Fix vruntime placement of new group entities
X-Mailer: git-send-email 2.20.1
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>

CFS allocates a group entity for each CPU with both vruntime and
exec_start set to zero. When the first task in the group becomes
runnable on that CPU, enqueue_task_fair() enqueues the group entity
with ENQUEUE_WAKEUP.

With exec_start equal to zero, entity_is_long_sleeper() returns false.
If the wakeup placement base is at least half the u64 range ahead of
zero, the signed comparison in max_vruntime() retains the group's zero
vruntime. When the group runs alone, update_min_vruntime() can then
move cfs_rq->min_vruntime back near zero. A task that slept across
that jump can wake with a vruntime far ahead of its peers and starve.

Place a group entity with zero exec_start directly at the wakeup base.
A group entity stays on its CPU. A task can have zero exec_start after
migration or inherit a valid vruntime at fork, so keep the existing
comparison for tasks.

Fixes: 388c4c1d1212 ("sched/fair: Sanitize vruntime of entity being migrated")
Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/sched/fair.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 84a007ca144b..3ee0c5b7f140 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4630,8 +4630,9 @@ static inline bool entity_is_long_sleeper(struct sched_entity *se)
 	struct cfs_rq *cfs_rq;
 	u64 sleep_time;
 
+	/* Place a group without execution history at the wakeup base. */
 	if (se->exec_start == 0)
-		return false;
+		return !entity_is_task(se);
 
 	cfs_rq = cfs_rq_of(se);
 

base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
