Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456335;
	b=AYvdaI3REvqfSB1b8GvQWw7xZAdwFsha1tn1qnAOaxbIdMnfYOSWWFT0ZBYT/plXfs8g
	 StN8CiCnCLJknCQVO74gpeGdhJzMEGsptY0Jq0vIWDNVobGfiBjaw5upLUv8Sd0RfGE95
	 mWwzurMMJaesLylEH3Wo4VunayGu0GW0grlPDJZoAG+3XNb7Kp3y8nhXOJTciUbEb8M94
	 wT7tvxqI8qb+ahTciq8qPhxb9vyLB9e2n5tG/luCQy5M9ZEds/a2LGORnFSFUljMZAJ4m
	 SvK2TU+P4CgOILDFVMGkwWbD6LCCaXBaiq3/JPL2bzUuGexw/jJqAuzMwzaoEj5V2Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GwgTyOeDwFEds4zMdDGm2a9D6xOWQExrYaoQFByj03U=;
	b=kUHntc+St+f6iZUD5vAz0qoSSBnabfNoU72eB5I+35B1CnKB2rj231YhAtyhOrt4a/5Q
	 1xd/gmIKooh6rxLaXrPEeYNPrUv9HETGTpDCPh97MxoCpQ/O2nB/6HChstMUdUJEtWJ7J
	 NXim8n62vJ5ZseGz+9NoX4pIyudPVtRZWVfIf+n/ghviSn0F8vEQiNN4CSrM2CZU+rx8e
	 I57PLVhUvI0O3gPxfPOmf9Q2BgxSG3AynKn6S7Yo14yR1UWNGY5exg/M5goLkmjT2K21o
	 Rdi6v1KlnDQ9rwmY9bg4UEbBuZLVmeN2J4MNJRmxkAkCZIKzzF0M43m0x9xqCGIM6ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0gxkJRi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6A6606A332
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0gxkJRi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DD871F00936;
	Wed, 16 Dec 2026 21:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456334;
	bh=GwgTyOeDwFEds4zMdDGm2a9D6xOWQExrYaoQFByj03U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X0gxkJRiONu5BE9v22gcUf8SluYOlKTWC0uMz90g8P3TWrEjezTH52Oyr/1VCYoTe
	 B7p69ApvWk04+ZxTtyilBq9FfIeQf61XxjIqQYhlF2gXPejjdj5dKV+kSpT0N1P1K8
	 eAkr3UMZOcTav7K6Wbjjv60kPucugAOVEOjZ8Itb5WcGsl+mz44m1y+2lC7cBYjORq
	 +8pg93BxILRIro1nCPw7RxoKaiui7Sf9FpQbRac/FwdmtH22YPY4j96ZjY+8qgK1ql
	 TYLg9tPeGsd1AiQyPi86BK0SanF3Rrj2pvkaQ9nzrqowuJQiU7+CUdKyZpssCwUr9o
	 gbLbv6rC+4j3A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	"Harry Yoo (Meta)" <harry@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mm/slab: don't queue the page cache work under krcp->lock
Date: Wed, 16 Dec 2026 16:25:32 -0500
Message-ID: <20261216212506.1917445-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121522-book-why-53ce@gregkh>
References: <2026121522-book-why-53ce@gregkh>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

[ Upstream commit 0983f88e2d6d734dc35cd9ba4f4c3b4082555024 ]

Commit 56292e8609e3 ("rcu/tree: Defer kvfree_rcu() allocation to a
clean context") deferred page allocations to a workqueue. To avoid
deadlocks with the scheduler, it used hrtimer to queue the work instead
of queueing it directly.

Commit d0bfa8b3c411 ("kvfree_rcu: Release a page cache under memory
pressure") later added a backoff mechanism under memory pressure, but
did not consider that queue_delayed_work() with delay = 0 immediately
queues the work and introduced the deadlock commit 56292e8609e3 tried to
avoid.

run_page_cache_worker() runs under krcp->lock, from kvfree_call_rcu()
callers that may hold more, such as set_cpus_allowed_force() under
pi_lock, so it kicks the refill work from an hrtimer. Under memory
pressure it instead queues the work with a delay of
rcutree.rcu_delay_page_cache_fill_msec, which may be 0, and a zero delay
queues it at once, taking pool->lock under krcp->lock.

With the delay set to 0, calling kvfree_rcu() on vmalloc memory under
pi_lock after a drop_caches makes lockdep report:

  Chain exists of:
    &pool->lock --> &p->pi_lock --> krc.lock

A zero delay also defeats the backoff, which is there to defer the
refill under memory pressure.  Clamp the delay to [1:100000] ms, so that
queue_delayed_work() always arms a timer, and update the documented
range.

Fixes: d0bfa8b3c411 ("kvfree_rcu: Release a page cache under memory pressure")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Link: https://patch.msgid.link/20261120083707.296481-2-zhanxusheng1024@gmail.com
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
[ sashal: adapted the kvfree_rcu_init() changes to kfree_rcu_batch_init() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/admin-guide/kernel-parameters.txt | 2 +-
 kernel/rcu/tree.c                               | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 50e988c8995fc..a244dffc19922 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4908,7 +4908,7 @@
 	rcutree.rcu_delay_page_cache_fill_msec= [KNL]
 			Set the page-cache refill delay (in milliseconds)
 			in response to low-memory conditions.  The range
-			of permitted values is in the range 0:100000.
+			of permitted values is in the range 1:100000.
 
 	rcutree.rcu_divisor= [KNL]
 			Set the shift-right count to use to compute
diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
index 8ec6958b5d817..2eba1d435e3c7 100644
--- a/kernel/rcu/tree.c
+++ b/kernel/rcu/tree.c
@@ -5005,12 +5005,12 @@ static void __init kfree_rcu_batch_init(void)
 	int cpu;
 	int i, j;
 
-	/* Clamp it to [0:100] seconds interval. */
-	if (rcu_delay_page_cache_fill_msec < 0 ||
+	/* Clamp it to [1:100000] milliseconds interval. */
+	if (rcu_delay_page_cache_fill_msec < 1 ||
 		rcu_delay_page_cache_fill_msec > 100 * MSEC_PER_SEC) {
 
 		rcu_delay_page_cache_fill_msec =
-			clamp(rcu_delay_page_cache_fill_msec, 0,
+			clamp(rcu_delay_page_cache_fill_msec, 1,
 				(int) (100 * MSEC_PER_SEC));
 
 		pr_info("Adjusting rcutree.rcu_delay_page_cache_fill_msec to %d ms.\n",
-- 
2.53.0

