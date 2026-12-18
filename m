Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586041;
	b=p38sTIkO+y1NDOLwcxPD1gpdzvSLEeDIJ5GEic9fwztas8OvUpOswoRnU4OKbycKYo/c
	 3yAy4WYBTO1b8J4KuaG+rxf6Utd8qqCxTASnB9ApTkTnkuzpWL0hKllmc3IoeRzm6sV9G
	 7b7E2GnajT+L1TTiIPS5A07AzxvO9U/JWcU/IOtxf950kF/qNi0dKy+6Ei/zmErSqLQ/l
	 nawcXjB2JAkx4LBh5DvaZ/7QY+nlgzgkRFLuOnQek4nkQZi8VeYi8vvee8ntMAUPbkHpr
	 krc+etBiM1beG2OQSqi7dpvIUglmYt1/v7r6DvPB+WSN+StMElbT8WdYwHWWfPiB+CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586041;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WiNv+XFXHaoSsPmZkfxIa90RroFVXWYf/h8PcPRaZNE=;
	b=GtHnf1XkXdD8a8kxAP8Gprv6qf+FX6WL1i9OsTl2rBiXCCdAPNrHwJTbsgvDb6KmgYMH
	 mLwd7TDxBvDPcIn+cfjO9tMn+Vo4iAC8Tjg3MQjCB3ZIunwIvOOIW8aHp/lq1p9n1XQe4
	 esmnFEcUxSEA/EuD2ELNt8GrJjcN4crSe8vuRQAlkpLgeZxqDrbXVTEnMZWxNza6LxkpT
	 /Tx3h8GaQpzeS2yY+vENv4g7Uf7QM1rMGVlX+Un9ICD1vH1yl81DpaFCCr6m0zRdqwRK2
	 scNKannOkvB4zWcQw4yD5XT+abHIMDNNuKY/CUZ3gdCoAXX7SKG9svOKKy6pye6hdyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMDyFU5x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F54606A32D;
	Fri, 18 Dec 2026 09:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMDyFU5x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827071F000D9;
	Fri, 18 Dec 2026 09:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586041;
	bh=WiNv+XFXHaoSsPmZkfxIa90RroFVXWYf/h8PcPRaZNE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fMDyFU5x4dC8tTFn0dRX58k3lfcHSwOA0IvCbxii+Kshq8riP3ZMYWrv/Vrp32Zbt
	 leGDNgJ7nh0uuHL1QFkoIl2jwmnjtm8XaeRWciWaZl4BVkYaXNfJGT8Iat3ZepYA9q
	 CrVxrJUjY0fOzH6XHzJSIBXK3qSJPmY2B6UanabHlvalQ/aLNzACUHC0urC2CX463P
	 x636+sj7CetgQ94lB4BJybb58sVQ+4DIyR7jnd25WJ0wvIAmoEl2TRLeYW9K5+SZOL
	 hJ9wlqA8e+LKKnh49en389k8FQEGEtNTR8GcD72UMxSk7wXrIlhstctPqU8xRziRiU
	 d4nJ9v9y9w8tg==
Subject:
 Re: [PATCH] net: marvell: prestera: Destroy the software FIB cache only once
From: netdev-bot+sashiko@kernel.org
To: 23159100078@stu.xidian.edu.cn
Cc: eladv6@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org,
 byu@xidian.edu.cn, 26031212453@stu.xidian.edu.cn
Date: Fri, 18 Dec 2026 09:27:20 +0000
Message-ID: <179758604004.3147.11835137083749827914@kernel.org>
In-Reply-To: <20261216062550.2959-1-23159100078@stu.xidian.edu.cn>
References: <20261216062550.2959-1-23159100078@stu.xidian.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the
  `prestera_router_init()` error path frees `sw->router` without…

--

net: marvell: prestera: Destroy the software FIB cache only once

This patch removes the second rhashtable_destroy() of kern_fib_cache_ht
from prestera_router_fini(). prestera_k_arb_abort() already frees the
entries and destroys that table. The patch addresses a KASAN
use-after-free reported during QEMU fuzzing.

Link: https://lore.kernel.org/r/178952253180.22033.10137454952622538480@kernel.org

> diff --git a/drivers/net/ethernet/marvell/prestera/prestera_router.c b/drivers/net/ethernet/marvell/prestera/prestera_router.c
> index 44c9c1fa31891..2cb734c6ef228 100644
> --- a/drivers/net/ethernet/marvell/prestera/prestera_router.c
> +++ b/drivers/net/ethernet/marvell/prestera/prestera_router.c
> @@ -1634,7 +1634,6 @@ void prestera_router_fini(struct prestera_switch *sw)
>  	prestera_k_arb_abort(sw);
>  
>  	kfree(sw->router->nhgrp_hw_state_cache);
> -	rhashtable_destroy(&sw->router->kern_fib_cache_ht);
>  	prestera_router_hw_fini(sw);

[Severity: High]
With this line gone, does teardown still hit the same double destroy one
call later, in prestera_router_hw_fini()?

drivers/net/ethernet/marvell/prestera/prestera_router_hw.c:prestera_router_hw_fini() {
	rhashtable_free_and_destroy(&sw->router->fib_ht,
				    prestera_fib_node_destroy_ht_cb, sw);
	WARN_ON(!list_empty(&sw->router->vr_list));
	WARN_ON(!list_empty(&sw->router->rif_entry_list));
	rhashtable_destroy(&sw->router->fib_ht);
	...
}

rhashtable_destroy() is just rhashtable_free_and_destroy(ht, NULL, NULL).
The first call frees the bucket table through bucket_table_free() and
leaves ht->tbl unchanged. The second call would then read tbl->future_tbl
and tbl->nest from freed memory and kvfree() the same table again.

KASAN stops at the first report, so the kern_fib_cache_ht splat may have
been hiding this one. Would the same fuzzing scenario now report a
use-after-free and double free of fib_ht in prestera_router_hw_fini()?

The prestera_router_init() error path reaches this too. Every label from
err_register_fib_notifier down to err_kern_fib_cache_ht_init falls through
to prestera_router_hw_fini().

The extra destroy seems to date back to commit 1e7313e83ef7 ("net:
marvell: prestera: Add cleanup of allocated fib_nodes"). That commit added
the rhashtable_free_and_destroy() call but kept the older
rhashtable_destroy().

Should the redundant rhashtable_destroy(&sw->router->fib_ht) in
prestera_router_hw_fini() be removed as part of this fix?

>  	kfree(sw->router);
>  	sw->router = NULL;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. The
commit message says the prestera_router_init() cleanup can stay as it is.
Is that error path safe against work the notifiers have already queued?

register_netevent_notifier() succeeds before register_fib_notifier() runs.
register_fib_notifier() replays the whole IPv4 FIB through
__prestera_router_fib_event() before it can fail. Each replayed entry
queues a work item that holds sw on the global prestera_owq:

	fib_work->sw = router->sw;
	INIT_WORK(&fib_work->work, __prestera_router_fib_event_work);
	prestera_queue_work(&fib_work->work);

The registration can still fail after that in two ways:

  - a later GFP_ATOMIC allocation fails and the callback returns
    NOTIFY_BAD
  - the dump is inconsistent FIB_DUMP_MAX_RETRIES times, which gives
    -EBUSY

The unwind then does:

err_register_fib_notifier:
	unregister_netevent_notifier(&router->netevent_nb);
	[ ... ]
err_kern_neigh_cache_ht_init:
	rhashtable_destroy(&router->kern_fib_cache_ht);
err_kern_fib_cache_ht_init:
	prestera_router_hw_fini(sw);
err_router_lib_init:
	kfree(sw->router);
	return err;

Unlike prestera_router_fini(), this path never calls
prestera_queue_drain(). Can the queued work then reach the freed router?

__prestera_router_fib_event_work()
  prestera_k_arb_fib_evt(sw, ...)
    prestera_kern_fib_cache_find()
      rhashtable_lookup_fast(&sw->router->kern_fib_cache_ht, ...)

prestera_router_neigh_event_work() items queued by the netevent notifier
in the same window look like they have the same problem.

Some work may run before the failure and insert prestera_kern_fib_cache
entries. This path uses plain rhashtable_destroy() with no free_fn, so are
those entries leaked, along with their fib_info references and HW objects?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216062550.2959-1-23159100078%40stu.xidian.edu.cn
