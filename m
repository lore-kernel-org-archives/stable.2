Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456724;
	b=DrD9xtL3b9b1nkxUVef7DQCbBUnDcd6V6Cj+q9v+r09L0OG1z5ILF8ZEtglX7HkVzvfa
	 sb5HRdIwQNxzdYv8N3qCI16kin1JsOocGaQufU9/in59Oerwgzzb8BjfOQSDMTkONthYi
	 y9wgq7TU1W6N7UDON9uM068El4iP5DZREl7vRbOlZmgvNb4NqJn8tF1hqZU8Xj+j+qxph
	 pZmWsG9CeLgxXcQbKjgjbdQHzFh0DlZ/R+winW8luVDmARMU9kcy0/7UPnaGWndNhf+5c
	 QbEytWi4Gu8A+++e7qK020gs5T40sv95pGlA0PcCPmlHAlhLDlIEeJ3Lu4DM/b9M1hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456724;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vCqaCqdkJ8zK399k1Uf0R4FMeXY/U0wHuESTv65Fw5U=;
	b=fzVumxXXO+UlOGtqOrx2U8+0OnEXB2on2iXJbmBmIKWe47py4Uhn4T+eqDljlA7dHOx/
	 HArtwdBxNg7Z5oAu+Qcnd0XUoQd9fCwtCk/m8fkBLOo73vV5XOvyOXrtG2JgHbipv8cqs
	 Y4rWf1nhw/lzRTO6Ibk1at6rwcAdrytVxMTyZzO5puPsPJk3vo9cNpriA9gyziabCLiog
	 DilCL7vJmYoaK4gvLhxZeBz8rzyLMDilaKGzD/GNhY+6DEVDwAS9MCaa25ehFzYRwlNZn
	 d1Au7jhwBvcb8i8siYfHgKaqdPnZUj5ZSIlR2aEamnAAg1vcfNXtr4todNfzbHwvrww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBzMjZDv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFC0606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBzMjZDv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71B901F00936;
	Wed, 16 Dec 2026 21:32:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456724;
	bh=vCqaCqdkJ8zK399k1Uf0R4FMeXY/U0wHuESTv65Fw5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SBzMjZDvSWZDXO9rsjcY/yFW7aeFZk68aBHtFW1pnxW0G5L3vtC6ms9+7NvrTlC8Q
	 WljWe+UkhNE7KGRnLARIRtlssPNmU8vx81h3T3cKBRh56xThdGGxxJ6/RUURPfjLQG
	 RKsLrwquff0wwI3TORoa7Q23UCAlS0t+0Im2uZb3EYmZbji2AxmTT+C7qB906YxcNn
	 g9Tj+Z3KSC/bv8JhrLW+LzPjSuj97WQRfW7YjKD/Uu4wKCpQ6+KqfAv9ZV3u42Glme
	 G8CSDSM3i1H7OULsoCZ1V7i8mvCFblaHP+N5XFPih39Nm5btbFk8/iPCjC1SizmYWV
	 xpZUniz6pzRFg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	"Harry Yoo (Meta)" <harry@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mm/slab: don't queue the page cache work under krcp->lock
Date: Wed, 16 Dec 2026 16:32:02 -0500
Message-ID: <20261216213128.1923713-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121522-kerchief-zesty-5bd1@gregkh>
References: <2026121522-kerchief-zesty-5bd1@gregkh>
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
[ sashal: Applied the unchanged kfree_rcu_batch_init() hunk in the RCU core instead of the slab allocator. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/admin-guide/kernel-parameters.txt | 2 +-
 kernel/rcu/tree.c                               | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 67eb9eba78f47..487127f0c35c8 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4772,7 +4772,7 @@
 	rcutree.rcu_delay_page_cache_fill_msec= [KNL]
 			Set the page-cache refill delay (in milliseconds)
 			in response to low-memory conditions.  The range
-			of permitted values is in the range 0:100000.
+			of permitted values is in the range 1:100000.
 
 	rcutree.jiffies_till_first_fqs= [KNL]
 			Set delay from grace-period initialization to
diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
index d39d7efdaf798..3cfb9f64aac89 100644
--- a/kernel/rcu/tree.c
+++ b/kernel/rcu/tree.c
@@ -4812,12 +4812,12 @@ static void __init kfree_rcu_batch_init(void)
 	int cpu;
 	int i;
 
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

