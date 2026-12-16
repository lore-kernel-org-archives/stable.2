Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456152;
	b=kuJCDid1Au88T4yAkj6aJCkBx+t2vmOxCiyLxdep0JhwyVizN4y5PP28cpkCg4INW5QU
	 5PH94Tc6aabkG/+7iXZjhm3+y0RmnQMB54jBD5eOkQ956VaYNpSWFhWef/F6y/A6ILMv6
	 IvS2ajsBsb3KBme1TNo7yYrTqkkBiJrNt2rA7Wh8oXbBmnz6mTJkQx7AEh2+S9XdM4Tgl
	 UxWQBmNk0jfQbhBi3fSXQHJWaT+DKLWJ+nyPuaUZ4WGtRHWX1ClRzUejwUCRj+jUeNrJZ
	 Av8N8l+oqtpIB/DmildyfKJfCOfnQ5zfgpvV4AUK2DWmI8B16UukgW9xRP1WdH7eT+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fQTycDA3bjvDAE6kUWKx0W45ayjExwDZ+gPhMGF2xhw=;
	b=GMBehB1dw2sOP8iBulmy60I/waKE0UWvXaFJf2CAx9j3ChcvQ+17Ahf5sif7XMGHUngE
	 0t+inf6VM4Zx/JFcQHP8W9Xx+wiYOkO7s35v95YzZElvoTOjcke/KaGbfYzISlRoA6XSE
	 dg8WQC9nzOswJaZfTIAJ06v5hVhE3pcsixcfrNStWwCdteU4nnhEcXYquJEJpl9ntKqSe
	 dGqRT25b+z5xH+jbXheWUDtiBEuL51iPGYUbQWeb4AQejI87TxCJ4b3UZzlbQywrNX7qR
	 GB+tLJlmXQAvzEvaDUl4h+R7rAwuTQ6Uj3NIO72rnQRFl4XvxDMjNUgIbBsKMhABH1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPgZdMe5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6255F606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPgZdMe5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671371F00936;
	Wed, 16 Dec 2026 21:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456152;
	bh=fQTycDA3bjvDAE6kUWKx0W45ayjExwDZ+gPhMGF2xhw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PPgZdMe5CwK9urr/yUwzhCwlZooo6Qr3JugnJODuJsc5mdaC045+dQszzS42wjr8I
	 o8PA9UU0y+9lT/dcLTzOHLkjZdNVEvT0rTd0Q65+6yp9VrkW9L1Cn9GHpd+Fv6GyEd
	 4HyLeTchG6Iz3F4vaQcMaBl1dliMf68HiJvc2YpBDr+f4es05y/CLyzxoRuVWkWZWx
	 eLH0kuV5xvSzL0yqDQfK3T+u1a0BtMnU9KL0tYVxqEnha8mT8whOqoW3VL9Fd7f9j4
	 W7Yxy7DiP+zEl4NGHyF05O9TQq4jg/cQ/2i6kNVjIpnKx6sbBxGj4GK+qR4VdWfwTi
	 fZok4sT22Rv3w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	"Harry Yoo (Meta)" <harry@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] mm/slab: don't queue the page cache work under krcp->lock
Date: Wed, 16 Dec 2026 16:22:30 -0500
Message-ID: <20261216212200.1912965-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121521-magical-corporate-ae35@gregkh>
References: <2026121521-magical-corporate-ae35@gregkh>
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
[ sashal: Applied the changes to kfree_rcu_batch_init() in RCU because kvfree_rcu() had not yet moved to SLAB. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/admin-guide/kernel-parameters.txt | 2 +-
 kernel/rcu/tree.c                               | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 5f2ecf40fad58..e8a2cd9a05a26 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -5154,7 +5154,7 @@
 	rcutree.rcu_delay_page_cache_fill_msec= [KNL]
 			Set the page-cache refill delay (in milliseconds)
 			in response to low-memory conditions.  The range
-			of permitted values is in the range 0:100000.
+			of permitted values is in the range 1:100000.
 
 	rcutree.rcu_divisor= [KNL]
 			Set the shift-right count to use to compute
diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
index c281866fb907f..ef5040f5a2288 100644
--- a/kernel/rcu/tree.c
+++ b/kernel/rcu/tree.c
@@ -5653,12 +5653,12 @@ static void __init kfree_rcu_batch_init(void)
 			WQ_UNBOUND | WQ_MEM_RECLAIM, 0);
 	WARN_ON(!rcu_reclaim_wq);
 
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

