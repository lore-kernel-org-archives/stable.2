Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498790;
	b=hPXMPRdRG345ZN63ovQ2pp5HWQPp5NnHZMPxATJKpDPKnHgqJW3AjL/8m7ATuiFnVHNb
	 3I55bUR5EmBpmLpRXVeytMHtxVTnKcP2+Q9RZ9688HmUcfTCyyGqLrEZyrr9rCOitBpXQ
	 kcLiZXrHj0VMx/9uLuD8CzYytW1MRPqZnuRBwxDEMByqAew7E2RadcbVj3AQ82GOIoMLB
	 yT6Tn/HzA181l3vBSm5rkftp7n3B+ZyCKFGwrRbcknfQmQuHRJF0Gg4RyWYNm1sAag490
	 DqO/5de7w5FwcCLkeuTebxIG1smUxiTtafSEcSPsfOcyeeCbKcvhH1M6SNmM225utEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498790;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BKnfg4DgIIRnuL+4uCyfzGiA6kt6dpQ39wDmDAjreLo=;
	b=pO3ByKVOU3tDQdqyX0W/sJW31d66s03JFB1y8gzAjZ9m97Up1Er4ACQCKwLfPvwAWsWn
	 /uZ/roaDaftDkEbDIqi6xHtODmriji894S7W71B0tVwDr81OLyo1P93DFXkjTXzr7cB6l
	 60OUaTh/hBSp+oELGOONUYWXqKsbKgAi3AvbYgBTc5b67lhfe0hI8ZNLqEuli0alrX004
	 JKRkWDDlXym+twR4altZWFZJoph1jk9QplkOPeI6XEBClB6WQfsX6etObtHlWCcckuqyu
	 3HWGKz6hMpljhTYGoSwJPAbjW0H0UsYTBVawFQYqnJiuyuyhPd4DkjctLXtPKbwx0JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bf7LajqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D412E606A31F;
	Mon, 28 Dec 2026 22:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bf7LajqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52161F000D9;
	Mon, 28 Dec 2026 22:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498790;
	bh=BKnfg4DgIIRnuL+4uCyfzGiA6kt6dpQ39wDmDAjreLo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bf7LajqISiPbcrfhkfgeiVdpY802E7BElp6gK5OYRb+cvfAXeu/KK5waG21BkRGrl
	 9lY+4d/0t1LGvBXiedCxcdbM6LK7FuAJ18XBzU8ElNivLBtpgR/pYkGpYb7zbdRXKw
	 fhCrTa9KxVH3OEfmR7e0J1MhtYkMhQHQyzMan2o2oypDxiGUg8Yrb3uRpBCQvd39dW
	 Tosj4dZx5ODxr4D5X/KzEpA+/fG88BCqaTzLNxks/0rNJtrDc90dKca/T86eFAaLcK
	 BLATQ+JdzwLRdWGzYooeNJk/Gn5R9uUp73vSKon0N/ksLShnKzPQnwRo3ezdIcavCH
	 a2u+zGGxEu98g==
Subject: Re: [PATCH net] gre: set SKB_GSO_GRE_CSUM when completing GRO
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 alexanderduyck@fb.com, bradfitz@tailscale.com, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Mon, 28 Dec 2026 22:59:49 +0000
Message-ID: <179849878938.2435140.8491465395640622703@kernel.org>
In-Reply-To: <20261224-gre-gro-csum-v1-1-5c829728dafb@jamessawyer.co.uk>
References: <20261224-gre-gro-csum-v1-1-5c829728dafb@jamessawyer.co.uk>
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

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Setting SKB_GSO_GRE_CSUM in gre_gro_complete() breaks the GRE
  checksum of every full-sized segment when the inner packet is UDP…
- [Medium] The patch is tagged `Cc: stable@vger.kernel.org` with a Fixes:
  tag from 2016, but its dependency on commit ab5b219a7340 ("net: gso:…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  gre_gro_receive() compares the wrong word when both GRE_KEY and…

--

gre: set SKB_GSO_GRE_CSUM when completing GRO

This patch makes gre_gro_complete() set SKB_GSO_GRE_CSUM instead of
SKB_GSO_GRE when the GRE header carries a checksum. gre_gso_segment() then
recomputes the GRE checksum when a merged packet is forwarded and segmented
again, which fixes the wrong checksum on a shorter last segment.

> Fixes: 2e598af7135d ("gre: Use GSO flags to determine csum need instead of GRE flags")
> Cc: stable@vger.kernel.org

[Severity: Medium]
Should the dependency on commit ab5b219a7340 ("net: gso: fall back to
skb_segment when fraglist cannot satisfy checksum") be recorded on the stable
tag? It is only mentioned below the --- line, so it is not in the committed
changelog.

On a tree without that commit, with rx-gro-list enabled, a forwarded fraglist
packet carrying a GRE checksum can take this path:

gre_gso_segment()
  skb_mac_gso_segment()
    ...
      skb_segment_list()      <- does not set up SKB_GSO_CB() csum state
  gso_make_checksum(skb, 0)   <- now reached, reads that state

Would every segment then get a wrong GRE checksum, where previously only the
short last segment did?

The note below the --- line says 6.1 and later already have the prerequisite.
The stable branches were not available for this review, so that was not
checked. The Fixes: tag points to a much older commit, and v5.10 for example
has this path for UDP fraglist packets.

Could the tag use the form from stable-kernel-rules.rst, for example:

Cc: <stable@vger.kernel.org> # 5.10.x: ab5b219a7340: net: gso: fall back to skb_segment when fraglist cannot satisfy checksum

or be limited to the versions that already have the prerequisite?

> diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
> index c8129782d39de..98200c4dbc13f 100644
> --- a/net/ipv4/gre_offload.c
> +++ b/net/ipv4/gre_offload.c
> @@ -242,7 +242,11 @@ static int gre_gro_complete(struct sk_buff *skb, int nhoff)
>  	__be16 type;
>  
>  	skb->encapsulation = 1;
> -	skb_shinfo(skb)->gso_type |= SKB_GSO_GRE;
> +	/* gre_gso_segment() only updates the GRE checksum of the segments
> +	 * if SKB_GSO_GRE_CSUM is set.
> +	 */
> +	skb_shinfo(skb)->gso_type |= (greh->flags & GRE_CSUM) ?
> +				     SKB_GSO_GRE_CSUM : SKB_GSO_GRE;

[Severity: High]
Can this give every full-sized segment a wrong GRE checksum when the inner
packet is UDP (SKB_GSO_UDP_L4) and the egress NIC has NETIF_F_GSO_GRE_CSUM in
gso_partial_features, as ice and mlx5 do?

The case in question is checksummed GRE with inner UDP, merged with
rx-udp-gro-forwarding enabled and then forwarded to such a NIC. need_csum is
now true for these packets, so the GSO_PARTIAL branch is taken:

net/ipv4/gre_offload.c:gre_gso_segment() {
    ...
		if (gso_partial && skb_is_gso(skb)) {
    ...
			partial_adj = skb->len + skb_headroom(skb) -
				      SKB_GSO_CB(skb)->data_offset -
				      skb_shinfo(skb)->gso_size;
			*pcsum = ~csum_fold((__force __wsum)htonl(partial_adj));
    ...
}

This correction assumes that the inner checksum seed was built from the
aggregate length. tcp_gso_segment() still does that:

	mss *= skb_shinfo(segs)->gso_segs;

Since commit 5f17ae0f595a ("udp: gso: Fix handling checksum in
__udp_gso_segment"), the UDP side uses a single MSS instead:

net/ipv4/udp_offload.c:__udp_gso_segment() {
    ...
	newlen = sizeof(*uh) + mss;
	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
    ...
}

Does that leave the GRE checksum off by (gso_segs - 1) * gso_size, with the
NIC then copying it into each wire segment?

Before this patch, the full-sized segments of forwarded GRO packets kept the
correct checksum of the first packet, and only a short last segment was wrong.
The mismatch already existed for locally built UDP GSO over checksummed GRE,
but this change newly sends forwarded GRO traffic through it.

Should gre_gso_segment() skip or adapt partial_adj for SKB_GSO_UDP_L4, or
should the UDP seed match what the GRE code expects?

This comes from reading the code and was not confirmed on hardware. On ice,
ice_tso() also subtracts the aggregate length from uh->check, so could the
inner UDP checksum be wrong on this path as well?

>  
>  	type = greh->protocol;
>  	if (greh->flags & GRE_KEY)

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but does
gre_gro_receive() compare the wrong word when both GRE_KEY and GRE_CSUM are
set?

net/ipv4/gre_offload.c:gre_gro_receive() {
    ...
		if (greh->flags & GRE_KEY) {
			/* compare keys */
			if (*(__be32 *)(greh2+1) != *(__be32 *)(greh+1)) {
				NAPI_GRO_CB(p)->same_flow = 0;
				continue;
			}
		}
    ...
}

With GRE_CSUM set, the word right after the base header holds the checksum and
reserved field, and the key follows it. gre_build_header() writes the options
in that order, and gre_parse_header() steps over the checksum before it reads
the key.

Two tunnels with different keys can have equal checksum words. For example,
keys 0x00000001 and 0x00010000 contribute the same amount to the 16-bit
ones' complement sum.

If the outer addresses and the inner flow also match, can packets from both
tunnels be merged under the GRE header of the first packet? The payload of one
tunnel would then be delivered, or segmented again and forwarded, under the
key of the other.

With this patch, the re-segmented packets would also get a freshly computed
valid checksum over the wrong key.

Could the key comparison skip the checksum section when GRE_CSUM is set?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-gre-gro-csum-v1-1-5c829728dafb%40jamessawyer.co.uk
