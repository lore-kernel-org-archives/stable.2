Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487733;
	b=swgOHRPaPJ4LbbYDdkSiEhn6zAwdr3jEJurKl1TjFybCgT+jzcdzeprhjGHenJd+F5x6
	 IqEI8pAzUhRXGtSusH+WUmnmk64sqvcnD6wJme4VLgKoL/ccVv6Mq7d5Y+wBAaL1VeeEU
	 V/KaL9k0XcOTAJYK+Rf1aNzCiDbVGZ1HS0ykiLODgCZwBoGr0I8p/udC1RGeW2dUfpghe
	 vyGqHlcHVvn86W8DpBIzw6yIgw3A4Z0BNtnnO5LVSo8vJkvMNzGEU1qc5RyOrYUt8knsf
	 HUAM7kP6AwOk4s6cGQu2PInv6JvDLUVqKPYMA+usIiYmW2hoZFXiOKkc9cEOhsxAb9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487733;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4K5fY/0/NzbGm/Qp3JKyGZmUANeBQfNwbc4oyL+dCA4=;
	b=nGfWgpKdwE2b/StypzcFOcq4EocYpjgBFGxjktrldkoE164CNR62LOxEKh3lIiPZDcGg
	 kVVGuv5lmKWWyJGZ10p49GuK4zZkAAYFPRCOVm+ymO04sJLpCWyL76+7PUu5QGqS0kt61
	 KmF5uhG/dp+gw8TXmVAnene0sq8yTjJ5r2uunjl4mRPPxPaeODryiIurdp7KVMY5lhGTV
	 uXWXAm1q8Nk2bl41Uql5tOdzch+LwiYNU9wwztU/poV4IZnspgZdAY7tWGkpp6nRIgEkQ
	 GzsIzw6Dzpn+mLvUuG/1eugMEvkpjt2gNi1j806RJM/RadBXtyBKCE8yBmKGJM6zLXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VggOpTb1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FB9606A31F;
	Mon, 28 Dec 2026 19:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VggOpTb1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2B131F000DA;
	Mon, 28 Dec 2026 19:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798487733;
	bh=4K5fY/0/NzbGm/Qp3JKyGZmUANeBQfNwbc4oyL+dCA4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VggOpTb1c1nZq3+E4ychIDgmWEihOhWN0mEhtTE93G0DMgn30ShoimWfIRj+tGI+a
	 CJgpRKTSH8D0T9a6DfhOOQL+85f7Q97Fcts0u3zIz2phebVEHCC3CU2RszTMmkI+Bq
	 Rzo6IF3xHuH+0K/G3COrZ97j8pD4/M5/rJj1iKmdD6nQESOJmRN1BvrrwWhMyW7DuZ
	 2l4clKht9pY8gyuoIxekSHLceGzKqvGPgG1MUVwdERjulLS9cZBS/b8RIVEIqFsr48
	 pCqyg+xE00l1M0wgHQ2zSlxkxiSyK/HaNtkaAtIyckj7QXY8wqmXa3Md+Pw12S5dhY
	 3dWeRHpYHdrNA==
Subject:
 Re: [PATCH net] xfrm: do not let xfrm4_transport_finish() return -EINVAL
From: netdev-bot+sashiko@kernel.org
To: xmei5@asu.edu
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kernel@vger.kernel.org,
 co+300a988eece0cda0@bugs.sh, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 19:55:32 +0000
Message-ID: <179848773252.179043.4790999061703153174@kernel.org>
In-Reply-To: <20261224194259.3815118-1-xmei5@asu.edu>
References: <20261224194259.3815118-1-xmei5@asu.edu>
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

Critical: 0 (1) · High: 1 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix closes only one of two return-value collisions on the
  line it modifies.
- [Medium] The commit message justifies the fix with an ownership claim
  that the code contradicts.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the IPv6
  counterpart has a similar return-value collision on !CONFIG_NETFILTER…
- [High] This problem wasn't introduced by this patch, but handle_esp()
  in net/xfrm/espintcp.c:52-55 discards the return values of…

--

xfrm: do not let xfrm4_transport_finish() return -EINVAL

On !CONFIG_NETFILTER builds, xfrm4_transport_finish() returns -iph->protocol
to request a resubmit, and inner protocol 22 collides with the -EINVAL value
that the IPsec protocol multiplexers read as a decline. The patch skips the
shortcut for that protocol number, so the packet is delivered through
xfrm4_rcv_encap_finish() instead.

> The loop then passes an skb
> that xfrm_input() has already consumed to the next handler, which reads a
> stale XFRM_SPI_SKB_CB() and dereferences an attacker-controlled offset in
> xfrm_input_state_lookup().
>
> xfrm_input() always consumes the skb, so it must never return a value that
> means "declined".

[Severity: Medium]
Is the statement that xfrm_input() always consumes the skb accurate?

On the path being fixed, xfrm4_transport_finish() in net/ipv4/xfrm4_input.c
returns before anything queues or frees the skb:

	if (!async && -iph->protocol != -EINVAL)
		return -iph->protocol;

xfrm_input() passes that value up unchanged, and ip_protocol_deliver_rcu() in
net/ipv4/ip_input.c keeps using the same skb:

	protocol = -ret;
	goto resubmit;

That looks like ownership being handed back to the caller, which is also what
the first sentence of the commit message describes.

Would it be more precise to say that an skb which has already been
decapsulated, with its control block overwritten, is offered to another
handler as if it were untouched?

The crash also seems to need a second handler registered after the one that
returned -EINVAL, for example the xfrm interface handler ahead of esp4. With
only esp4 registered, xfrm4_rcv_encap() in net/ipv4/xfrm4_protocol.c leaves
the loop, sends an ICMP port unreachable and frees the skb.

Could the commit message mention that precondition, so that backporters can
judge exposure?

> diff --git a/net/ipv4/xfrm4_input.c b/net/ipv4/xfrm4_input.c
> index f6f2a8ef3f884..eea188b74e18b 100644
> --- a/net/ipv4/xfrm4_input.c
> +++ b/net/ipv4/xfrm4_input.c
> @@ -55,7 +55,7 @@ int xfrm4_transport_finish(struct sk_buff *skb, int async)
>  	iph->protocol = XFRM_MODE_SKB_CB(skb)->protocol;
>  
>  #ifndef CONFIG_NETFILTER
> -	if (!async)
> +	if (!async && -iph->protocol != -EINVAL)
>  		return -iph->protocol;

[Severity: High]
Can this still leak the skb when the inner protocol is 0?

For inner protocol 0 with async == 0, the new condition in
xfrm4_transport_finish() is true and the function returns -0, which is 0.
Callers read 0 as "skb consumed", but at this point the skb has been neither
freed nor queued.

A next header of 0 appears to get this far. esp_input_done2() in
net/ipv4/esp4.c only filters IPPROTO_NONE:

	if (err == IPPROTO_NONE)
		err = -EINVAL;

and xfrm_input() in net/xfrm/xfrm_input.c only rejects negative values:

	if (nexthdr < 0) {

The 0 is then returned through:

xfrm4_transport_finish()
  -> xfrm_input()
    -> xfrm4_rcv_encap()

ip_protocol_deliver_rcu() resubmits only for ret < 0, and on the ESP-in-UDP
path udp_queue_rcv_one_skb() in net/ipv4/udp.c treats ret <= 0 as handled. It
looks like nothing frees the skb in either case, so the skb, its secpath with
the xfrm_state references, and its dst reference are all lost.

A peer with a transport-mode ESP SA, or a local user able to configure SAs in
a user/net namespace, could repeat this until memory is exhausted. The early
return of 0 predates this patch, but it is the same kind of return value
collision on the line being changed.

Should protocol 0 be excluded here as well, for example:

	if (!async && iph->protocol && iph->protocol != EINVAL)
		return -iph->protocol;

or could the shortcut be removed, so that these packets go through the
NF_HOOK()/xfrm_trans_queue() path, which takes ownership of the skb?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but does
handle_esp() in net/xfrm/espintcp.c leak the skb when this shortcut is taken?

It discards both return values:

	if (skb->protocol == htons(ETH_P_IPV6))
		xfrm6_rcv_encap(skb, IPPROTO_ESP, 0, TCP_ENCAP_ESPINTCP);
	else
#endif
		xfrm4_rcv_encap(skb, IPPROTO_ESP, 0, TCP_ENCAP_ESPINTCP);

With CONFIG_NETFILTER=n, a synchronously decrypted transport-mode ESP-in-TCP
packet makes xfrm4_transport_finish() return -iph->protocol and leave the skb
for the caller to resubmit. handle_esp() neither resubmits nor frees it.

Each such packet would then be lost, along with its skb, secpath/xfrm_state
references and dst reference. After this patch, only inner protocol 22 avoids
this on IPv4.

The IPv6 call looks affected in the same way, since xfrm6_transport_finish()
in net/ipv6/xfrm6_input.c returns 1 with the skb still live.

Removing the synchronous shortcut would cover the IPv4 case. Alternatively,
could handle_esp() honour the resubmit request? This comes from reading the
code and was not reproduced.

[Severity: Critical]
This isn't a bug introduced by this patch, but can the IPv6 counterpart hit a
similar return value collision and end up in a BUG_ON()?

On !CONFIG_NETFILTER builds, xfrm6_transport_finish() in
net/ipv6/xfrm6_input.c requests a resubmit with a positive value:

	if (!async)
		return 1;

For ESP-in-UDP over IPv6, xfrm6_udp_encap_rcv() forwards that 1 unchanged,
although its own comment says:

 * Returns >0 if skb should be passed to UDP.
 * Returns <0 if skb should be resubmitted (-ret is protocol)

udpv6_queue_rcv_one_skb() in net/ipv6/udp.c only returns early for
ret <= 0, so the decapsulated skb falls through to normal UDP processing:

udpv6_queue_rcv_one_skb()
  -> udp_csum_pull_header()
    -> skb_pull_rcsum(skb, 8)
         BUG_ON(len > skb->len);

By then skb->len is the inner payload length chosen by the sender, and there
does not seem to be a length check on the way. A synchronously decrypted
transport-mode packet with an inner payload of 1 to 7 bytes would then trigger
the BUG_ON() in softirq context.

With a longer payload, the first 8 bytes are stripped and the rest of the
decrypted data is queued to the encapsulation (IKE) socket instead of going to
the inner protocol.

Should xfrm6_udp_encap_rcv() translate the resubmit request into the form its
UDP caller expects, or should the IPv6 shortcut be dropped too? This also
comes from reading the code and was not reproduced.

>  #endif
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224194259.3815118-1-xmei5%40asu.edu
