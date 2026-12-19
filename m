Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703194;
	b=DlBxxiBiH1XhANaVajK5f+6htqnUqks29JxhcnG4UDEba+u9RFxxZbvYTdw1AHAxHeZL
	 rl8m9nDDk0zRQckoYtEUBCmTAU5xIjUnkuS2SbuRf6d/t4SCDdahH/jyr6ZfXaGZEZjH4
	 9lV3Euu50DoG+yAgEGIp3oQu9mrxEY1ivHXd2jMCOCPZKvqxjNaRljI8IZ5UL3sQDk93u
	 zkxHK58jsszvla8ZuvZGv9Rn7k0+f9soHGyo1bVZXbRv7pkc9mIKhlMR4/co8Bdq/BaP7
	 kC+G/cIQ7S8O+IZ8WWv5KfMiFKrptf5Pqw7uCt7+4u14RLf86xwm1J8eoqAhxQtjNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703194;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=itIX+EVGs3FPXf4e4SZAumxVG3gOf7WLAeYdjoj3J+c=;
	b=Xp/jVRJjp8/D36qXJFiZjmWqPHKFD51j5arhvfFGz4zLZ6yminbJPEw4VvkEIz85nDy8
	 R2OWwAE9bg4jduvXpbolIE1+XjaS1+yNDnslJmV8/DrTevTcNk/fRL7nIPF2Za8/L6Llu
	 cQTQuJtaglQOolaBervR7LHSFNOFzc7DVIxLvhTo0PTyGsVmBZ1QQ3b23duSoHvp3gOUX
	 ysGnpFzPmGG24j1N/JD0DuRTJLdmkGo71g2FF9nad3jK24i1LwueUaS+GjumLoMDCUcp9
	 EbcKfffBmgycC+yqaQaxA9lwmE2jQTnIZyJm5PdAVs33NEN4eKBWZV/XHQqvkj0S/mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lm3XBcCF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D16606A32F;
	Sat, 19 Dec 2026 17:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lm3XBcCF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558021F000D9;
	Sat, 19 Dec 2026 17:59:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703194;
	bh=itIX+EVGs3FPXf4e4SZAumxVG3gOf7WLAeYdjoj3J+c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lm3XBcCFaSEaIjVl5OKKmY2sqqaRueuf7TvU3l+vs+qMTU1vqQ5ghhgZQoFrBejuh
	 JRNLFGBSG7LTZl05sBs41jVcpOMPvMPgAKVmyQRxrOPwdQvVM2TmPVzDxoPWRtp2qI
	 aXiRlHV34jKC5LZe4LvD6rdkySakSWLD0FvhIVGIKZjlsxPfH1DbFq2AFsPAC4PoGW
	 HjcwFDAEeQKrbpn970fQahTCZ8YikwhFxow4WxVm8Uv5BIyLVtdNowV0MqN6SDDQCM
	 5tWx1JHQbVOzfdTsdbcpC59I/m0EEOfui1vp6HQKZOMcODU1prhnUBAGMJnQKB+e5m
	 69gjVqhzebtIQ==
Subject:
 Re: [PATCH net] net: dst: release the child of an xfrm queueing bundle
From: netdev-bot+sashiko@kernel.org
To: devnexen@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 ipsec@lists.linux.dev, stable@vger.kernel.org
Date: Sat, 19 Dec 2026 17:59:52 +0000
Message-ID: <179770319285.3147.13571522478618520266@kernel.org>
In-Reply-To: <20261218072605.64955-1-devnexen@gmail.com>
References: <20261218072605.64955-1-devnexen@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: dst: percpu_counter UAF in dst_count_dec() during IPv6
  netns exit

--

> diff --git a/net/core/dst.c b/net/core/dst.c
> --- a/net/core/dst.c
> +++ b/net/core/dst.c
> @@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
>  
>  static void dst_destroy(struct dst_entry *dst)
>  {
> -	struct dst_entry *child = NULL;
> +	struct dst_entry *child = xfrm_dst_child(dst);
>  
>  	smp_rmb();
>  
> -#ifdef CONFIG_XFRM
> -	if (dst->xfrm) {
> -		struct xfrm_dst *xdst = (struct xfrm_dst *) dst;
> -
> -		child = xdst->child;
> -	}
> -#endif
>  	if (dst->ops->destroy)
>  		dst->ops->destroy(dst);
>  	netdev_put(dst->dev, &dst->dev_tracker);

[Severity: High]
This fixes the leak, but it also means the IPv6 child route of a
queueing bundle is now released from inside dst_destroy_rcu(), and I
think that can run after the per-netns IPv6 dst counter is gone.

During netns teardown, xfrm_net_pre_exit() -> xfrm_policy_flush() ->
xfrm_policy_kill() purges polq.hold_queue. Freeing those skbs drops
the DST_XFRM_QUEUE bundles through dst_release(), which queues
dst_destroy_rcu() with call_rcu_hurry(). ops_undo_list() then only
does synchronize_rcu_expedited(), which does not wait for queued
callbacks. It then goes on to ip6_route_net_exit(), where
dst_entries_destroy(&net->ipv6.ip6_dst_ops) frees the percpu counter
and clears fbc->counters. The rcu_barrier() in cleanup_net() only
comes after ops_undo_list() returns.

When dst_destroy_rcu() finally runs, xfrm6_dst_destroy() drops
xdst->route, and the new dst_release_immediate(child) drops the last
reference on a counted IPv6 route (for example one from
ip6_rt_cache_alloc() without DST_NOCOUNT). dst_count_dec(child) then
calls dst_entries_add() on net->ipv6.ip6_dst_ops, and
percpu_counter_add_batch() dereferences freed or NULL per-cpu memory.

Before this patch the child was simply leaked, so this path was never
reached for queueing bundles. Commit ac888d58869b already pointed out
the same gap for bundles with dst->xfrm set. This change extends it
to DST_XFRM_QUEUE bundles, which only need xfrm_larval_drop=0 and an
IPv6 policy without states. With user namespaces that looks reachable
by an unprivileged user tearing down its own netns, and it would
oops the host.

Switching to dst_release() for the child would not help, since the
count is still dropped from an RCU callback after
ip6_route_net_exit(). How do you want to close this? Something like
an rcu_barrier() before the IPv6 route counters are destroyed, or
releasing the child outside the RCU callback? Either way I think this
needs to be handled together with the leak fix rather than after it,
given the stable tag.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218072605.64955-1-devnexen%40gmail.com
