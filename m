Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355680;
	b=btNx+dWl9VUNeDh1Rj1xKKUchJabUl3CHJ9nvzssivWvoM1hS/JF38lwL/azAfMjjwOW
	 PMTnMdxyKUvMZogox2yJm5uZI6MeL9OOsmwBIGP9RIEZg+2MzxglEzdangcFjffeYC/Ny
	 U5VsLT+iz8E7dsWnis77VPhyuzYE6zReGiKDF1c/WXukOz+3QWR/Q0hyHkfEhIubioIsu
	 w0tpFFdj7QlbjzhN3IeP6bmkw5689Z6bf+OVcb5Oyy4TUs0E9QmeOhRORSokOUcm05/uO
	 9IaEG5duFPQ1yTNLOTLkQXu5qAipCz87ZM2/3LOgoU3bA4qE/8+fQMVn5P30uyg3bCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355680;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bdl+JogLi6xsklD4dTIF7/qIsh1yV5f0ZSMTJsNWhAU=;
	b=RNGcU718p1kPcatE3CkHolJaloibDpCvLkoBZDS9OmEmsRzLQh8aZ9K+wHJ+Ay9IiSDK
	 JPgX53pBZiJH2pnCUx48VEVEKfeYpg2jtUm1MMeJvG56adBN3DaEn1hRHskfWjMyr41pi
	 8RrnrKtu7pH+f03pFpWe+L6jHBdHwvPTVx3UtwPPq9KWf1L30uF4zuzZS35IhXvOOH+U/
	 bSZUz+fzFoNeIwv2i7toBsMlzpA4cOz8J2LOjC6kSk2e3+RnlaMgc/i/GHuHJD5sVZFXN
	 3GeOmSUBrFIR1o7roWZYlunVXlC5GzBzS5mYCAJEvB2/yH4Hf6XXiqbS4lCZti4BlJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yANJx2Cx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B4C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yANJx2Cx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B7BB1F00936;
	Tue, 15 Dec 2026 17:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355679;
	bh=bdl+JogLi6xsklD4dTIF7/qIsh1yV5f0ZSMTJsNWhAU=;
	h=Subject:To:Cc:From:Date;
	b=yANJx2CxAvmOkj210+0w57JH2ewPD60/3SJhbbylzdZaRIH6BDUGPhRogecNy4cgq
	 6sF/Jy5OhHLMJY7kybXUUGFDVILj3Tfa5ujN1M9NdcYb4zQpF5bi8m+7jM14xlLsyV
	 8hwTJcKz0qaBgZWpo/GiLdOA5Y9BQAU7wKdKExho=
Subject: FAILED: patch "[PATCH] mm/slab: don't queue the page cache work under krcp->lock" failed to apply to 6.1-stable tree
To: zhanxusheng@xiaomi.com,harry@kernel.org,urezki@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:21:23 +0100
Message-ID: <2026121522-kerchief-zesty-5bd1@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 0983f88e2d6d734dc35cd9ba4f4c3b4082555024
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121522-kerchief-zesty-5bd1@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

