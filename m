Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586043;
	b=TznrV5Le8SbnKd8Hf5Y9B/ROUS2U06lganm/ZVmgbgIwipADh43AufG3EqMPfZMbF8VN
	 ErJ4hlHvy2CJF8hy54mrV0bRfL+BXpUnPMOiR2V45FOrMbVkhxZo4e5XqJsBCdv16iW4Q
	 BViUdom4aTr7He4B0QwGGlw11WVLT12P/8owsmGH7h7WwvIkqVxxAjx0t0CKPyoQs5dTV
	 NKFrRuIfbBW7vgs1sa0CIvXB0SClpHmBS6nEDc6OLmahn0jxtyztOI9O2vjTCbZJ2JUCi
	 VGzNMlsPCh3Qcgh+/LBceTxjs233vv/5hMQJE+T2wha7iW9ElAqMOmKvNhR/NQerKGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586043;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fORSyz5uTYEnmWw7phxgMcfPFiPwZl18GljiH6JY00E=;
	b=p2Qy241oBDxscQ79Z5W0e9wphjxSiKBij69srkacY/xyqau7eVhJJi5WMsBIfBkopGYa
	 F73HGHnEg4jTKSUpL0O0srPm9GsdDT6AtArZGgpxr0e/n2UTTcPgXhxzzfjG5tFb6Ydc7
	 qF9YsiXDLFS8sBe7lVSw+oubjIupGXakK+ibiQqv7lmJ2JrquL7rzWiI2SM3e9xr1U36b
	 l1UE79OinVVOIxMvA1bjC/t1hV2+/Jv7JpIJZDENAO94c5UKgNxa3XLUUJNyPWrAMkOyo
	 heLXgh2g+qb1WqVsv6Q49KXGFkrPlOrdIsvxeiqAQw+euDpQJqHeyiJQE672giObX0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gL4U1uKy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B391606A68B;
	Fri, 18 Dec 2026 09:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gL4U1uKy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35DE71F000DE;
	Fri, 18 Dec 2026 09:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586042;
	bh=fORSyz5uTYEnmWw7phxgMcfPFiPwZl18GljiH6JY00E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gL4U1uKyyMHB0YJQpcPpmzwqOd+6N106OqkMiQ3Dr6Lmv5iioBusvKxIL/0VVx9Z5
	 7jNP4vD4vxqr8rO5yPPtdJ+/qApm5BOxNcz8idKMf5rnch1Wl91prk4jHW4dcfn8ei
	 9V5YXCa4YJGpsU2YtdUEOpJ2NBKPnVZWOjKCovpCqLPeO07JrErOIrdFN4MLg2i3KE
	 5/00oJkktxeh9PIWa/3lHIRESRIr8Lb7rRaMqIJ5L3upDT/YirageKv22tOTmprgL+
	 GJFChOdeOiG92LiaDe5E8F9miAyg8zHEHuNrC2L1dyBqeOlRmdStgzXq/QyZKFRRvb
	 oYiZxWcZg9mlA==
Subject:
 Re: [PATCH] net: marvell: prestera: Destroy the hardware FIB table only once
From: netdev-bot+sashiko@kernel.org
To: 23159100078@stu.xidian.edu.cn
Cc: eladv6@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org,
 byu@xidian.edu.cn, 26031212453@stu.xidian.edu.cn
Date: Fri, 18 Dec 2026 09:27:21 +0000
Message-ID: <179758604175.3147.5415397135092467709@kernel.org>
In-Reply-To: <20261216062550.2959-2-23159100078@stu.xidian.edu.cn>
References: <20261216062550.2959-2-23159100078@stu.xidian.edu.cn>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: the same router teardown path still
  double-destroys a second rhashtable, kern_fib_cache_ht.
- [Low] The commit message understates the impact.

--

net: marvell: prestera: Destroy the hardware FIB table only once

This patch removes a redundant rhashtable_destroy() on fib_ht in
prestera_router_hw_fini(). The table has already been freed by
rhashtable_free_and_destroy() earlier in the same function.

Link: https://lore.kernel.org/r/178952253180.22033.10137454952622538480@kernel.org

> Code review of prestera_router_hw_fini() showed that it calls
> rhashtable_free_and_destroy() on fib_ht and then rhashtable_destroy()
> on the same table. The latter calls the former again and accesses
> bucket storage that has already been freed.

[Severity: Low]
Should this say "double free" instead? With free_fn == NULL, the second
rhashtable_free_and_destroy() call skips the element walk. It still runs
this on the stale ht->tbl:

lib/rhashtable.c:rhashtable_free_and_destroy() {
    ...
	next_tbl = rcu_dereference_raw(tbl->future_tbl);
	bucket_table_free(tbl);
    ...
}

bucket_table_free() then calls kvfree(tbl). It also calls
nested_bucket_table_free() if tbl->nest is set. So the second call frees
the bucket table a second time, as well as reading freed memory.

> diff --git a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c b/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
> index ccf6cf98920f2..63d34468abe49 100644
> --- a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
> +++ b/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
> @@ -102,7 +102,6 @@ void prestera_router_hw_fini(struct prestera_switch *sw)
>  				    prestera_fib_node_destroy_ht_cb, sw);
>  	WARN_ON(!list_empty(&sw->router->vr_list));
>  	WARN_ON(!list_empty(&sw->router->rif_entry_list));
> -	rhashtable_destroy(&sw->router->fib_ht);
>  	rhashtable_destroy(&sw->router->nexthop_group_ht);
>  	rhashtable_destroy(&sw->router->nh_neigh_ht);
>  }

[Severity: High]
This fixes fib_ht. Does the caller, prestera_router_fini() in
prestera_router.c, still destroy kern_fib_cache_ht twice in the same way?

prestera_router_fini() first calls prestera_k_arb_abort(), which does:

drivers/net/ethernet/marvell/prestera/prestera_router.c:prestera_k_arb_abort() {
	rhashtable_free_and_destroy(&sw->router->kern_fib_cache_ht,
				    __prestera_k_arb_abort_fib_ht_cb,
				    sw);
	rhashtable_free_and_destroy(&sw->router->kern_neigh_cache_ht,
				    __prestera_k_arb_abort_neigh_ht_cb,
				    sw);
}

Then, right before it calls the function this patch changes, it does:

drivers/net/ethernet/marvell/prestera/prestera_router.c:prestera_router_fini() {
    ...
	prestera_k_arb_abort(sw);

	kfree(sw->router->nhgrp_hw_state_cache);
	rhashtable_destroy(&sw->router->kern_fib_cache_ht);
	prestera_router_hw_fini(sw);
    ...
}

rhashtable_free_and_destroy() never resets ht->tbl. The second
rhashtable_destroy() on kern_fib_cache_ht reads tbl->future_tbl from the
freed table and then calls kvfree() on it again.

This runs on every unbind or module removal through:

prestera_device_unregister()->prestera_switch_fini()->prestera_router_fini()

It looks like rhashtable_destroy(&sw->router->kern_fib_cache_ht) dates
from commit 4394fbcb78cfe1. Commit 333fe4d033fa5a later added
prestera_k_arb_abort() with its free_and_destroy calls but kept the old
destroy. kern_neigh_cache_ht is only destroyed once, inside
prestera_k_arb_abort().

Should the rhashtable_destroy() of kern_fib_cache_ht in
prestera_router_fini() also be removed in this patch? Without that, driver
removal still frees memory twice in the same teardown path after this fix
is backported.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216062550.2959-2-23159100078%40stu.xidian.edu.cn
