Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681907;
	b=JcruZN/3C0/zdlc4Mxv57c9aUts3C4sK8Gtb+MrLyToH5GLHFlULa6d7BhrQWkObDZrp
	 vTXg3k+bF2Wbe9NkIe7i0T1R//qoGDZMcG7DxRklNaMnf4VULCp8evFtA2WboeF4UIWsH
	 fLsDMVKWVYDq/sapPAMVYEZuHBegt614idAFsJX56kYax8NS/rdouHM23FS9gmiI1uo+3
	 Aiql/V9I0XbXgrgPwxdma8yeIISnHWAzF+gtu9VAG+ePJT8mZQ2ZjSOvu0jwIVnh4AELg
	 WboHPnt4GJ5lgBG9RM7lDXdYNSfYPxZQzLxx4zsWQxoVZ6ueuzPGOiWaI1tjO9HJPgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681907;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Feh0g0D778QE/Xj0zCb08cJlkDzi05KFqyz4Uu/MMaU=;
	b=SXlhWIiYF2mTYdP58jcAEgNuPYwdhbGE0/6WjZ/4lzKArWNmtbvYayvuDYcZVEX4TXm1
	 09flyTd8Q2peiYrthGVZuNDUqYazOViqwjgFy+NrsKy1ZAw56huhZjotT8j/te8TAuOkl
	 lFaoo1X8jitPWrXSSpO6/51/7CuEBR0zXwVNtOYrLnhQGyvZFX3xpUwtEU/eD85z35zuk
	 CBGHCVSwPPkx2sWkik/kJi9RIcYs7hhyszmtzejBDiiignw6TdMcVKgS0JKiDLmfmRqpj
	 Tczvo6RZvTViOoCPm433NCJnflov9LaXjTRoVKezNS8lFN9N1H88g0MunOofHIZCT7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSLtV8Vq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303AA606A31F;
	Thu, 31 Dec 2026 01:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSLtV8Vq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AA471F000DA;
	Thu, 31 Dec 2026 01:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798681906;
	bh=Feh0g0D778QE/Xj0zCb08cJlkDzi05KFqyz4Uu/MMaU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OSLtV8Vq7Ga8wtaRXJeKJUmtWm8aUQiVJPPCEqpRhxxRZNyJcJVe6IFK73kPE9Txe
	 nANyhf6pfUEKeAghSnKQGXhy8O5v7Pg5aR6mH6RahcBSMSXcIi7SQyHojFDh+gpbEz
	 PFpjNbiSgBZA5Sritrfm+DyNd3pGxX1dHXqTH84ZTMqR3w3MFhKHSVauFChvJyOu55
	 +B3nXpW4spIYCzQDAq9kY0O6+NUMDCU8k4+SsvH+oJBBjH5sRIgwRiobXPkJGZZdNo
	 Jgi6wFYZc8hQDBuAwtiycJ7zo8SF/3ih7XhpjgTRzzb0XdP6NDAILAe1bUtQOSVtKe
	 YKDj35jKcHQ1w==
Subject:
 Re: [PATCH net 1/2] inet: frags: fix use-after-free of sockets in reassembly
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: edumazet@kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, magnus.karlsson@intel.com,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 31 Dec 2026 01:51:45 +0000
Message-ID: <179868190565.2435140.7041151803089843969@kernel.org>
In-Reply-To: <20261229015145.221-2-sbfmt06@gmail.com>
References: <20261229015145.221-2-sbfmt06@gmail.com>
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

- [Medium] In inet_frag_reasm_prepare() (net/ipv4/inet_fragment.c), the
  new sock_efree() conversion runs refcount_add(skb->truesize,…

--

inet: frags: fix use-after-free of sockets in reassembly

This commit changes how inet_frag_reasm_prepare() treats the socket of the
fragment that completes a packet. An skb with sock_efree() is charged to its
socket again and switched to sock_wfree(), and an skb with any other
destructor unknown to is_skb_wmem() is orphaned. This addresses
use-after-free reports seen with AF_XDP copy mode through veth and with netem
combined with a vrf.

> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f809ba8b5f7d2..afe71b940ead8 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c
> @@ -571,6 +571,16 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
>  	struct sock *sk = skb->sk;
>  	int delta;
>  
> +	if (sk && skb->destructor == sock_efree) {
> +		/* skb_orphan_partial() left a reference without a charge.
> +		 * Charge skb again, so that the code below keeps sk alive and
> +		 * ip_do_fragment() can use sock_wfree() for the fragments.
> +		 */
> +		refcount_add(skb->truesize, &sk->sk_wmem_alloc);

[Severity: Medium]
Can this refcount_add() saturate sk->sk_wmem_alloc and leak the socket?

The charge for skb->truesize is added in inet_frag_reasm_prepare() without a
limit, before inet_frag_wmem_reserve() gets to check one:

net/ipv4/inet_fragment.c:inet_frag_wmem_reserve() {
    ...
	do {
		if (old <= 0 || (u64)old + charge > limit)
			return false;
	} while (!atomic_try_cmpxchg(&sk->sk_wmem_alloc.refs, &old,
				     old + charge));
    ...
}

This would need sk_wmem_alloc to already be above INT_MAX - skb->truesize, so
ordinary sockets should be bounded well below that by sk_sndbuf. A tun socket
has a much larger limit, though:

drivers/net/tun.c:tun_chr_open() {
    ...
	tfile->sk.sk_sndbuf = INT_MAX;
    ...
}

If such a socket has almost 2 GiB of sock_wfree() charged skbs in flight, for
example in a slow qdisc, and another of its skbs went through netem and
completes a fragment queue with sock_efree(), the addition overflows:

include/linux/refcount.h:__refcount_add() {
    ...
	else if (unlikely(old < 0 || old + i < 0))
		refcount_warn_saturate(r, REFCOUNT_ADD_OVF);
}

inet_frag_wmem_reserve() then returns false, but freeing the skb later can't
undo the saturation, so the socket would never be freed.

A tun socket in this state may already be able to saturate the counter through
the unconditional add in skb_set_owner_w(), so this looks like a second site
for an existing exposure. However, the comment above inet_frag_wmem_reserve()
gives tun and saturation as the reason for the bounded reservation, and the
new code bypasses it for skb->truesize.

Would it work to reserve the whole q->truesize with inet_frag_wmem_reserve()
in the sock_efree() case, and only replace the destructor and call sock_put()
once that has succeeded?

> +		skb->destructor = sock_wfree;
> +		sock_put(sk);
> +	}
> +
>  	if (sk && is_skb_wmem(skb)) {
>  		/* skb->truesize is already charged to sk, and is part of
>  		 * q->truesize. inet_frag_reasm_finish() settles the charge.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229015145.221-1-sbfmt06%40gmail.com
