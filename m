Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890675;
	b=1Ate7BcST6qm+hueSSDIMrVenTX54Zl81gSua9yJPloCRBSXLWTH0PC2w2FgHMaxbqbG
	 DV7kZlFQSpzCs8Q2OavUKNay8HCjWffnjfQBGLmD1sWQ/6+2xUgUDo1DTqH+lF+4c4vZu
	 q84qJkRk0uXqNKSsg2aLMSDH/a60XK598cwyXX9Axd2ImtShREnPG+wMighwn5YATNur2
	 0v95qQKHtunnqf/1+jFeIObLJ5TxClZ7L35aplIIOOCT3NI3Pag+zwLNS1QP4HGUHLFgB
	 IAu3pxJpCysPXuxcTSOvgAsu5fLT5y8Q740LMfhgD38pxXkN9YSQlSoRD9zv6KPABig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890675;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8eJgp2IDYtDirxNxAUEfy0pAGHYxReZH7yRIn8/hFEY=;
	b=HEUy3qL5dEDVd4y3QuSZhso3+ECrHq/1B9evK/xdpcgqp/Ze07FjiLdx5jUtq3vrxJHo
	 xkY+BFMyBDnlghrhsubCLVMexkggjs3NMjLYAjMqxUQutXCF0hXM/GlJByQhhZeMNJpnL
	 2SmCceAynXY+oc2hiIJ76VjtIpdvWrCpt7iqVVx9aZyNHURUDy6Nz1GcJNecPu00qTgNP
	 izpi8ZxGaLAWQbk3/YFxRIofh1zlAG0l6IaIL4n5ZofhoqBDFPhi+TnteojOQ9WwItLMZ
	 g/vqkoCOLhxEpo7F/Mc48Tq145N2CUvx0oqIwS2BCELHF1x+MmEtVq7NeA+WRDePIbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMlyI7Kg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F416A606A31A;
	Thu, 10 Dec 2026 08:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMlyI7Kg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062B91F0092B;
	Thu, 10 Dec 2026 08:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890674;
	bh=8eJgp2IDYtDirxNxAUEfy0pAGHYxReZH7yRIn8/hFEY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NMlyI7KgqXSkkpRZ8fBG0sjZrOUFbXz3kew4bqg7csCyMNZNag73Bpr2Z0+x0l4hn
	 r2nWP3MzAHQP+H0evkVDgv8hAWGpsaw2DZJ8HTfcOeRA/rn1J1cGEM3NIRj/MO9tSA
	 9l2WhK4CF+rlplTcqy35hcJGB4b30R90DJyC7OKZP6FsWivDx/ueEmdnYYKgYtQD8m
	 TG0VwO4/rWp509SjZtnp07ki8BYm1LZFz75HgKHggHug3RD08/V/MSjKeqph2othyR
	 wxYu0jSjJ7w09FYF8Mja2ey5thPHr8YnqDyUgtFfIMHVHJVULSgBQGGiToeGx1x/t7
	 i20hisvfOeLSA==
Subject:
 Re: [PATCH ipsec v3] xfrm: use the frame's own socket in the too big checks
From: netdev-bot+sashiko@kernel.org
To: rmustafin@cloudlinux.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 10 Dec 2026 08:17:53 +0000
Message-ID: <179689067351.3148.33244166449591959@kernel.org>
In-Reply-To: <20261207141707.927138-1-rmustafin@cloudlinux.com>
References: <20261207141707.927138-1-rmustafin@cloudlinux.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: the same NULL dereference this patch
  fixes in __xfrm6_output() can still be reached through the IP-TFS…
- [Medium] The patch changes the IPV6_DONTFRAG test in __xfrm6_output()
  from the caller's sk to skb_to_full_sk(skb) (xfrm6_output.c:91).

--

xfrm: use the frame's own socket in the too big checks

This patch changes the IPV6_DONTFRAG test and the local error test in
__xfrm6_output() so they use skb_to_full_sk(skb) instead of the sk
argument. This avoids a NULL dereference in xfrm_local_error() when a
vxlan or geneve tunnel passes its own socket as sk for a forwarded frame
that has no skb->sk.

> diff --git a/net/ipv6/xfrm6_output.c b/net/ipv6/xfrm6_output.c
> index 44b221a09a0c8..d383116459089 100644
> --- a/net/ipv6/xfrm6_output.c
> +++ b/net/ipv6/xfrm6_output.c
> @@ -88,14 +88,14 @@ static int __xfrm6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
>  
>  	toobig = skb->len > mtu && !skb_is_gso(skb);
>  
> -	if (toobig && xfrm6_local_dontfrag(sk)) {
> +	if (toobig && xfrm6_local_dontfrag(skb_to_full_sk(skb))) {
>  		xfrm6_local_rxpmtu(skb, mtu);

[Severity: Medium]
Can this hand the outer tunnel endpoint address to the socket that sent
the inner frame?

Before this change, tunnelled frames could not take this branch. vxlan
and geneve pass their kernel tunnel socket as sk, and that socket never
sets DONTFRAG. ip6_tunnel passes NULL. Now the DONTFRAG decision comes
from skb->sk, which is the inner sender's socket.

xfrm6_local_rxpmtu() always takes the destination from the current
network header:

net/ipv6/xfrm6_output.c:xfrm6_local_rxpmtu() {
    ...
	fl6.oif = sk->sk_bound_dev_if;
	fl6.daddr = ipv6_hdr(skb)->daddr;

	ipv6_local_rxpmtu(sk, &fl6, mtu);
}

For a tunnelled frame, that header is the outer one that
udp_tunnel6_xmit_skb() or ip6_tnl_xmit() pushed. Unlike
xfrm6_local_error(), this code does not check skb->encapsulation.

skb->sk also survives the trip into a host tunnel. Neither
____dev_forward_skb() (veth) nor skb_scrub_packet() orphans the skb,
even when it crosses netns. On the bridge path, the only orphan is in
br_netfilter.

So a UDPv6 socket in a container with IPV6_DONTFRAG and
IPV6_RECVPATHMTU set, neither of which needs privilege, could receive
an IPV6_PATHMTU cmsg through this path:

ipv6_local_rxpmtu() -> np->rxpmtu -> udpv6_recvmsg() -> ipv6_recv_rxpmtu()

That cmsg would carry the host netns underlay VTEP or tunnel endpoint
address and the host xfrm MTU.

For a non-GSO frame to arrive here too big, one of these has to hold:

- vxlan or geneve is not a bridge port (tc/bpf redirect, collect_md),
  so skb_tunnel_check_pmtu() with reply=false returns 0 and transmit
  continues.
- The xfrm aware MTU is below IPV6_MIN_MTU.
- ip6_tunnel/ip6gre is in the IPV6_MIN_MTU clamp window of
  ip6_tnl_xmit().

Sockets in the same netns that use IPV6_RECVPATHMTU over such tunnels
would also see the tunnel endpoint and outer MTU instead of their real
destination.

Would it make sense to use the inner header when skb->encapsulation is
set, as xfrm6_local_error() does? Another option is to take the
DONTFRAG/rxpmtu path only when sk == skb_to_full_sk(skb), or at least
only when both are in the same netns.

>  		kfree_skb(skb);
>  		return -EMSGSIZE;
>  	} else if (toobig && xfrm6_noneed_fragment(skb)) {
>  		skb->ignore_df = 1;
>  		goto skip_frag;
> -	} else if (!skb->ignore_df && toobig && sk) {
> +	} else if (!skb->ignore_df && toobig && skb_to_full_sk(skb)) {
>  		xfrm_local_error(skb, mtu);

[Severity: High]
Is the fix complete? The IP-TFS too big check seems to have the same
mismatch between the sk argument and skb->sk.

For an IP-TFS SA, xfrm_bundle_create() installs the mode output
callback:

	dst1->output = xfrm[i]->mode_cbs->output;

So IP-TFS frames go to iptfs_output_collect() and never reach
__xfrm6_output(). For a frame that vxlan or geneve forwards, the sk
argument is still the tunnel socket from udp_tunnel6_xmit_skb() ->
ip6tunnel_xmit() -> ip6_local_out(), and skb->sk is NULL.

With xtfs->cfg.dont_frag set, iptfs_output_collect() does:

	if (xtfs->cfg.dont_frag && iptfs_is_too_big(sk, skb, pmtu)) {

and iptfs_is_too_big() checks only the sk argument:

net/xfrm/xfrm_iptfs.c:iptfs_is_too_big() {
    ...
	if (sk)
		xfrm_local_error(skb, pmtu);
	else if (ip_hdr(skb)->version == 4)
		icmp_send(skb, ICMP_DEST_UNREACH, ICMP_FRAG_NEEDED, htonl(pmtu));
	else
		icmpv6_send(skb, ICMPV6_PKT_TOOBIG, 0, pmtu);
    ...
}

__ip6_local_out() has already set skb->protocol to ETH_P_IPV6. So
xfrm_local_error() reaches the unchecked dereference:

net/xfrm/xfrm_output.c:xfrm_local_error() {
    ...
	else if (skb->protocol == htons(ETH_P_IPV6) &&
		 skb->sk->sk_family == AF_INET6)
    ...
}

That looks like the same null-ptr-deref as the one in the commit
message. On IPv4, xfrm4_local_error() returns early when
skb_to_full_sk() is NULL, so the frame is dropped silently and never
reaches the icmp_send() fallback.

The subject reads as covering the xfrm too big checks in general, but
only __xfrm6_output() changes. The IP-TFS site is mentioned only below
the "---" line, so it won't be in git history or visible to stable
backporters. The notes there say two earlier reviews also pointed it
out:

https://lore.kernel.org/all/20260908224856.1591189-1-kuba@kernel.org/
https://lore.kernel.org/all/179369310739.488856.16665150928122536725@kernel.org/

Could iptfs_is_too_big() be gated on skb_to_full_sk(skb) in the same
way? Alternatively, xfrm_local_error() could use skb_to_full_sk(skb)
and return on NULL, which would stop the oops at both sites.

>  		kfree_skb(skb);
>  		return -EMSGSIZE;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207141707.927138-1-rmustafin%40cloudlinux.com
