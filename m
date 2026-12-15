Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355674;
	b=3qykVwj3d9Pbk/8huOat162TDAp95g/RRP1Gn/ue+wEvBWJmcPVlb3w9a2bsiDWiRlE0
	 9rzji5P1935+URPy7AHcm0KUHDh/ZqctaKsQGMW4ucrAgYJXP//CFta4gte0LbR6wZ4af
	 B8P8bnj8mKvz0A62C4mlKcMlAi4hYphh/hzoT9fiauS/3STyrN68kwTXDoL8OhmuhYQ+v
	 cWYwxBLEh02BH54BIRpQqLlZ/q3sYfbbsEtgZGXOXJ9uu5BaTMWDI1zDcHHZnnVR8Wmyu
	 fYBU+tbwbR41ULy3JaPz1H34Frcr1j/lpmiRdsK7EKCzifKDEL+9VNSmDhR8nWIe6ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355674;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1KssKjoV9DSbeHhqoV+dyGhBcR/+BVsjJ4u6yTX+tFU=;
	b=EcZ6Biiq3ZSHxPnmdc+RHjY3EJLBQXUlmBTMz/EMYWCEfiMo4L+SpB+9VnFECqt062dX
	 fatkV2tvKYF3ZKfgySnkTTDwL+7Oeay6dYqtgRtv++OkKNZQw80GGhGTwbpx8d99ht0At
	 QUkt2tzS43iQKVvwLZKLIHBXK86CO/r2hs5DN/cAggcZhPc5FZY+paI9Jf3ZxWWSoQlVc
	 Z2fJsvp3jVZTOWsj3AR2pRN76wp8LYgHowTlEohoELPNuNfiTYcc1bzudCNMRwyNYOb5x
	 dbEM5aD3Cnfg7/UFP64Eo+ds439YHMnrsYLf0cLkZH7WeMJwQAYMEobFcWz8Yi7OO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s7sRhbUX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68325606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s7sRhbUX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851B71F00936;
	Tue, 15 Dec 2026 17:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355674;
	bh=1KssKjoV9DSbeHhqoV+dyGhBcR/+BVsjJ4u6yTX+tFU=;
	h=Subject:To:Cc:From:Date;
	b=s7sRhbUXSd+VpkNS1o0aNTua0p8Ukm/G6SDH5Vp+ppGKD/djIGt+7kZQDQxALiM1I
	 TZyvyJvQSNIm1gqHB/+xjEAT5r6uuf0m0QfWZ0UkoohrrAK43NwcZrMkld9P3/1Yqw
	 DnVNaH1dJRXQyVmpMzgiHSa7g9DHz9OfjAHUW5MI=
Subject: FAILED: patch "[PATCH] mm/slab: don't queue the page cache work under krcp->lock" failed to apply to 6.12-stable tree
To: zhanxusheng@xiaomi.com,harry@kernel.org,urezki@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:21:21 +0100
Message-ID: <2026121521-magical-corporate-ae35@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 0983f88e2d6d734dc35cd9ba4f4c3b4082555024
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121521-magical-corporate-ae35@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0983f88e2d6d734dc35cd9ba4f4c3b4082555024 Mon Sep 17 00:00:00 2001
From: Zhan Xusheng <zhanxusheng@xiaomi.com>
Date: Fri, 20 Nov 2026 16:37:07 +0800
Subject: [PATCH] mm/slab: don't queue the page cache work under krcp->lock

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

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd9..0d1d76a6af70 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -5763,7 +5763,7 @@ Kernel parameters
 	rcutree.rcu_delay_page_cache_fill_msec= [KNL]
 			Set the page-cache refill delay (in milliseconds)
 			in response to low-memory conditions.  The range
-			of permitted values is in the range 0:100000.
+			of permitted values is in the range 1:100000.
 
 	rcutree.rcu_divisor= [KNL]
 			Set the shift-right count to use to compute
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 41dea01a8c1f..6fb453118641 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -2262,12 +2262,12 @@ void __init kvfree_rcu_init(void)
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

