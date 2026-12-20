Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775188;
	b=XVSvpDh4HfvDFdSx7KroclQAtLV6my1PEJwqH54Q80bzdtcaXagovb1HT1+9IUoY8avQ
	 1Cta0YgPhGaRlGs59MTUUlXXtscvK9Q1l6Y7CGspdAwtCYW4VyxhOwou7jntd330TLkqC
	 xQdZbcJ1Vf16ogaRNNueKCM+F1+7xyi8R7R7/O5gtstVxqtMmHuLry/YQufznxxSFGwYU
	 9ekpIZbs68MEIJXnYFQPrhlBCGQag5KK2+vVVt+svas9cvY/WewOoLOTH+FRrSmsiX48F
	 hecFaSV9U80fIYhxwkSD4Mt5UdEDiEX9U6UODVi2lDySRdYVxkKcdMIYLXesg67eLbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775188;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AbHNErFOLEafUfNbMWuFISz4fiR7pkcBTTOaIZ2U4ps=;
	b=41E6FSCN47b22+kHYhM65s6jJWqTUVhA4U6nEvuHkw/cqrnLwE0g7AYBhSlvdwp/4H0N
	 GWVgxOOp4a6iyUS25TGVVdgMg7xA5N+nhgyMXjrAjpAO09iNNIjOmGSrxrBEsL/4gowoF
	 8CM7SNyQbPxK72R/9Mou+WHqOKQZuB+UiF8xdQpD4LJS+vrDoRU+yxsGi4j4eE5YUOFiv
	 5Ba1a/dtnbtrEHc6MgcK6zKMpC8oVBDCk1tJc0laH7FlerphSicsakdadLD6J216dYasB
	 9nmTZ2x2lw793uzfQV/Q1sOcdxv1b68NTFDmhgC6aYepButjoiJFinT5c6mvyp4mErA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghRoq7t9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D5E606A336;
	Sun, 20 Dec 2026 13:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghRoq7t9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8A51F000D9;
	Sun, 20 Dec 2026 13:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797775188;
	bh=AbHNErFOLEafUfNbMWuFISz4fiR7pkcBTTOaIZ2U4ps=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ghRoq7t90p4eEO2gPD/UZexq7dGs1WGtVLWHqjywiwGJ+9J24XOwMERiJIrp5V2bR
	 rhxRvmq3V7ydTyW+B6kWsuaeKyWeUEWIK1NqupPIqE43QGFbVHF4fFSSj6jA/7NJnq
	 ZyIdAJEa18UJPa7p1pF7YmannX06bynYtKGc8faaoQi9wz6bm9VhL/eFgUZihzhbUe
	 UwGkUL3dBFQnWBMyrFIjIxe0uP3IikeyIfafE8fx0dHT2FYCi/DkEYbs9w46d7PVHa
	 SwqngexJHDU04mmRCUTQWnAy3CG6newGSZFJsyRrfyiBLEZYjzrCSBsYpJQ9zPZXat
	 79LyTO20qKjCA==
Subject:
 Re: [PATCH net v3] net: reject oversized heads in alloc_skb_with_frags()
From: netdev-bot+sashiko@kernel.org
To: zhaogongyi@bytedance.com
Cc: netdev@vger.kernel.org, willemb@google.com, jasowangio@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 yanhaishuang@cmss.chinamobile.com, narcisav.kernel@gmail.com,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 13:59:47 +0000
Message-ID: <179777518710.3147.5980770679151803542@kernel.org>
In-Reply-To: <20261216134050.9165-1-zhaogongyi@bytedance.com>
References: <20261216134050.9165-1-zhaogongyi@bytedance.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch fixes one caller of the faulty retry, but the retry
  itself is left unchanged.

--

net: reject oversized heads in alloc_skb_with_frags()

This commit adds a check to alloc_skb_with_frags(). If header_len exceeds
SKB_WITH_OVERHEAD(KMALLOC_MAX_SIZE), the function fails with -EMSGSIZE
before it calls alloc_skb(). The goal is to stop the pfmemalloc retry in
kmalloc_reserve() from reaching the allocator warning in
___kmalloc_large_node().

Link: https://lore.kernel.org/all/willemb.2a642f9c61714@google.com/
Link: https://lore.kernel.org/netdev/20261108180953.67715-1-yanhaishuang@cmss.chinamobile.com/

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..76ab0444a7097 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -6964,6 +6964,9 @@ struct sk_buff *alloc_skb_with_frags(unsigned long header_len,
>  	int nr_frags = 0;
>  
>  	*errcode = -EMSGSIZE;
> +	if (unlikely(header_len > SKB_WITH_OVERHEAD(KMALLOC_MAX_SIZE)))
> +		return NULL;
> +

[Severity: Medium]
This covers the alloc_skb_with_frags() callers. Can other callers still
reach the pfmemalloc retry in kmalloc_reserve() with an impossible size?

The first attempt in kmalloc_reserve() is quiet. The retry passes the
caller's flags through unchanged:

net/core/skbuff.c:kmalloc_pfmemalloc() {
	if (!gfp_pfmemalloc_allowed(flags))
		return NULL;
	...
	return kmalloc_node_track_caller(obj_size, flags, node);
}

gfp_pfmemalloc_allowed() is true for a PF_MEMALLOC task, for an OOM
victim, or when __GFP_MEMALLOC is set. In that case an obj_size above
KMALLOC_MAX_SIZE reaches WARN_ON_ONCE_GFP(size > KMALLOC_MAX_SIZE, flags)
in ___kmalloc_large_node() without __GFP_NOWARN.

ppp_write() is one example. It only checks the lower bound on count:

drivers/net/ppp/ppp_generic.c:ppp_write() {
	...
	if (count < PPP_PROTO_LEN)
		return -EINVAL;
	ret = -ENOMEM;
	skb = alloc_skb(count + pf->hdrlen, GFP_KERNEL);
	...
}

count is bounded only by MAX_RW_COUNT. Opening /dev/ppp needs
CAP_NET_ADMIN in the user namespace.

Would an OOM-victim task that writes more than KMALLOC_MAX_SIZE to a PPP
unit hit the same warning through this chain?

ppp_write()->alloc_skb()->__alloc_skb()->kmalloc_reserve()->
    kmalloc_pfmemalloc()->kmalloc_node_track_caller()

Head expansion may be a second route, though I have not confirmed it end
to end. With the new limit, SKB_HEAD_ALIGN(header_len) can be exactly
KMALLOC_MAX_SIZE. If such a head was served from reserves,
pskb_expand_head() does this:

	if (skb_pfmemalloc(skb))
		gfp_mask |= __GFP_MEMALLOC;

	data = kmalloc_reserve(&size, gfp_mask, NUMA_NO_NODE, NULL);

Here size is osize + nhead + ntail, which is above KMALLOC_MAX_SIZE.
Could that reach the same retry? pskb_carve_inside_header() and
pskb_carve_inside_nonlinear() follow the same pattern.

Would it make sense to also handle this in kmalloc_reserve() or
kmalloc_pfmemalloc()? For example, the retry could fail quietly when
obj_size exceeds KMALLOC_MAX_SIZE, or add __GFP_NOWARN in that case. The
-EMSGSIZE check here could stay for the errno.

The patch is Cc: stable. Could the commit message mention that these
other paths are still exposed?

>  	if (unlikely(data_len > MAX_SKB_FRAGS * (PAGE_SIZE << order)))
>  		return NULL;
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216134050.9165-1-zhaogongyi%40bytedance.com
