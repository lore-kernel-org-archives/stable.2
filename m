Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681908;
	b=3UZB6n/EoGhPaAVBQiUZmxu8OmHAjfpxiT9fkLy2HbTiUzJJhfsQ8b9nfxp7VHQJs/RK
	 rU0pIUyARkrNxBrykJcNWu8Nx/Zpkmd2zmWiU3BDH0nxKuUeusVEseGtDp0jG6o/0tP+H
	 ENsoJubsTo5d4dkZvuptBg3VcxKbD+KQCFk85JaEG0OZflPvDust0FM9NADA+8Aqz83W6
	 /JeQbhGjwhoHRhoT7gNBDG8Zetyd07Krq5Wiw2+EqyXR2NthwBUcPT0/to5MLnbD6rMqa
	 0TTk1SWuP6JY3TfZnYedafmPWuPrw9IBxHxCUTA06oVciOmcqHn28WvNisjySJ1ls6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681908;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4cqDVkDq0ex+OsgIdWHE5qQdr5Vw1r8OEuTKZhb19hQ=;
	b=mh4bXOV0ji8ZrgeIhR6NzhkSt1u2c5me4L0s8RKmCbz/A746d+UXpK4gIrAOZU0GdsKX
	 jvjObPtvCqdkweIEmyAo5PsqmdFafnyQaclxaLb39yxWh11NbhUjGb4wiaArNLBl8Vj4z
	 eDrzATFglfYaSOsdkX/NEUY8RQFeJQ4GtXGeYRplVkOrTLHpYCG4XIH/CHL4rLolYTFon
	 21hsz3boEesYMwzmwAxb65rh6gpCWuNE6xampRXTiDI29V6HAmQE+HwMvT4hmTCGADglv
	 rUh+HYeNsDkwHGknXNPFIAGMJe0aGFL4dSW880UVIwSNLTipsXkjEMfN7ka62ycO2nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlzzHZIH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC1E606A683;
	Thu, 31 Dec 2026 01:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlzzHZIH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B7ED1F000DA;
	Thu, 31 Dec 2026 01:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798681908;
	bh=4cqDVkDq0ex+OsgIdWHE5qQdr5Vw1r8OEuTKZhb19hQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RlzzHZIHNGm+pcARlYQHcDnNNCU200DPyvlWEQsTn8c4njNSo035W6vYqsmdfUc8M
	 4TRgrw3mWQ9Nz5zd9odL3oyNtHBQNrYq+WW9AhgsXoSC16Y/KQ0+K9DA1Td9PqfQeF
	 GCZaKUBfwprY6D9saCKVGz47fMzAADAbhICGBlKcPbcsJLQ+q62a9bT5v2aUITJODe
	 dG1HTxTOa6y3F/h9XZM5/abgWvZXhQS4BGdHyq16cKI0AGg2Bxw70du9MnHpz04noE
	 4yNOoge/e1xe0xnxBiqBmOrS7jYF0/tjgi+vQpUgIR9tD9mYvA6VV8OqwaNBChl+Xk
	 W8KcUgVKoeESw==
Subject: Re: [PATCH net 2/2] ip: fix use-after-free of sockets when
 fragmenting a frag_list
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: edumazet@kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, magnus.karlsson@intel.com,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 31 Dec 2026 01:51:46 +0000
Message-ID: <179868190690.2435140.12858016119012536712@kernel.org>
In-Reply-To: <20261229015145.221-3-sbfmt06@gmail.com>
References: <20261229015145.221-3-sbfmt06@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch is tagged Cc: stable, and the only 6.18 backport
  difference the commit message names is that is_skb_wmem() still lives…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the vrf IPv4
  transmit path can leak stale kernel memory through ip_do_fragment().

--

ip: fix use-after-free of sockets when fragmenting a frag_list

This commit makes ip_do_fragment() and ip6_fragment() take the slow path for
frag_list skbs whose truesize is not charged to the socket, for example after
skb_orphan_partial() in netem. The fast path sets sock_wfree() on each
fragment, which could drop the last socket reference too early and lead to a
use-after-free.

> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
> and 6.18.71. There, is_skb_wmem() is still in net/core/sock_destructor.h.

[Severity: Low]
Is the header location the only difference that matters for the 6.18
backport?

The new call in net/ipv6/ip6_output.c:ip6_fragment():

	if (skb->sk && !is_skb_wmem(skb))
		goto slow_path;

makes that object reference all three destructors used by the inline helper:

	return skb->destructor == sock_wfree ||
	       (IS_ENABLED(CONFIG_INET) && skb->destructor == __sock_wfree) ||
	       (IS_ENABLED(CONFIG_INET) && skb->destructor == tcp_wfree);

In v6.18, __sock_wfree() and tcp_wfree() are not exported to modules, and
IPV6 is still tristate. With CONFIG_IPV6=m, would a backport that only adds
the sock_destructor.h include fail at modpost with both symbols undefined in
ipv6.ko?

The exports were added by commit f0de88303d5e ("net: make is_skb_wmem()
available to modules"), which the commit message does not mention. This was
checked against v6.18 and not 6.18.71, so it would not apply if the exports
were added separately in between. Mainline is not affected.

Was the 6.18.71 test done with CONFIG_IPV6=m? Could the commit message name
f0de88303d5e or its two exports as a stable prerequisite, or could the stable
version test only exported destructors such as sock_wfree or sock_efree?

> diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
> index cc192ced800a5..89fca30fd588d 100644
> --- a/net/ipv4/ip_output.c
> +++ b/net/ipv4/ip_output.c
> @@ -826,6 +826,10 @@ int ip_do_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
>  		struct sk_buff *frag, *frag2;
>  		unsigned int first_len = skb_pagelen(skb);
>  
> +		/* sock_wfree() below needs a truesize that is charged to sk */
> +		if (skb->sk && !is_skb_wmem(skb))
> +			goto slow_path;
> +

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
the slow path of ip_do_fragment() leak stale kernel memory for IPv4 packets
sent through a vrf?

drivers/net/vrf.c:vrf_process_v4_outbound() only makes the base IPv4 header
linear, and it does not validate ip4h->ihl:

	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
		goto err;

	ip4h = ip_hdr(skb);

The skb then reaches net/ipv4/ip_output.c:ip_do_fragment() through:

vrf_process_v4_outbound()
  vrf_ip_local_out()
    dst_output()
      ip_output()
        ...
          ip_do_fragment()

There, the header length is taken from ihl and compared only with the mtu:

	hlen = iph->ihl * 4;
	...
	if (mtu < hlen + 8) {

ip_frag_next() later copies that many bytes from skb->data, without checking
that they are in the linear area:

	skb_copy_from_linear_data(skb, skb_network_header(skb2), state->hlen);

Consider an AF_PACKET SOCK_RAW packet larger than a page, with ihl = 15 and
DF clear, sent through a vrf whose egress device has a smaller mtu.

packet_snd() makes only hard_header_len bytes linear by default, so after the
pull in vrf_process_v4_outbound() and the removal of the Ethernet header,
20 linear bytes remain. ip_frag_next() copies 60.

Would each transmitted fragment then carry 40 bytes from beyond skb->tail in
its IP options area? This was found by reading the code and has not been
reproduced.

Could vrf_process_v4_outbound() reject ihl < 5 and pull ihl * 4 bytes,
re-reading ip4h after the pull?

>  		if (first_len - hlen > mtu ||
>  		    ((first_len - hlen) & 7) ||
>  		    ip_is_fragment(iph) ||

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229015145.221-1-sbfmt06%40gmail.com
